package com.example.elsa_store.service.impl;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

import java.util.Optional;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.security.crypto.password.PasswordEncoder;

import com.example.elsa_store.constant.Role;
import com.example.elsa_store.entity.Store;
import com.example.elsa_store.entity.User;
import com.example.elsa_store.exception.AppException;
import com.example.elsa_store.exception.ResourceNotFoundException;
import com.example.elsa_store.repository.DeviceTokenRepository;
import com.example.elsa_store.repository.NotificationRepository;
import com.example.elsa_store.repository.OrderRepository;
import com.example.elsa_store.repository.UserRepository;
import com.example.elsa_store.security.AccessGuard;

/** Chủ / quản lý cấp lại mật khẩu cho nhân sự: đúng phạm vi, mã hoá mật khẩu, đăng xuất phiên cũ. */
class StoreMemberPasswordTest {

    private final UserRepository users = mock(UserRepository.class);
    private final AccessGuard accessGuard = mock(AccessGuard.class);
    private final PasswordEncoder encoder = mock(PasswordEncoder.class);
    private final StoreMemberServiceImpl service = new StoreMemberServiceImpl(
            users,
            mock(OrderRepository.class),
            mock(NotificationRepository.class),
            mock(DeviceTokenRepository.class),
            mock(UserAccountFactory.class),
            accessGuard,
            encoder);

    private Store store;
    private User owner;
    private User manager;
    private User staff;

    private User user(long id, Role role, Store of) {
        User u = User.builder()
                .username("u" + id)
                .password("old-hash")
                .role(role)
                .store(of)
                .build();
        u.setId(id);
        when(users.findById(id)).thenReturn(Optional.of(u));
        return u;
    }

    @BeforeEach
    void setUp() {
        store = Store.builder().build();
        store.setId(1L);
        owner = user(1L, Role.STORE_OWNER, store);
        manager = user(2L, Role.STORE_MANAGER, store);
        staff = user(3L, Role.STAFF, store);
        when(accessGuard.requireStoreManager()).thenReturn(store);
        when(accessGuard.currentUser()).thenReturn(owner);
        when(encoder.encode("MatKhauMoi1")).thenReturn("new-hash");
        when(users.save(any(User.class))).thenAnswer(inv -> inv.getArgument(0));
    }

    @Test
    void ownerResetsStaffPasswordAndLogsThemOut() {
        int before = staff.currentTokenVersion();
        service.resetPassword(3L, "MatKhauMoi1");
        assertEquals("new-hash", staff.getPassword());
        assertEquals(before + 1, staff.currentTokenVersion(), "phiên đăng nhập cũ hết hiệu lực");
        verify(users).save(staff);
    }

    @Test
    void ownerCanResetManagerButManagerCannot() {
        service.resetPassword(2L, "MatKhauMoi1");
        assertEquals("new-hash", manager.getPassword());

        when(accessGuard.currentUser()).thenReturn(manager);
        manager.setPassword("old-hash");
        assertThrows(AppException.class, () -> service.resetPassword(2L, "MatKhauMoi1"));
        assertEquals("old-hash", manager.getPassword());

        service.resetPassword(3L, "MatKhauMoi1");
        assertEquals("new-hash", staff.getPassword(), "quản lý vẫn cấp lại được cho nhân viên");
    }

    @Test
    void cannotTouchOwnerOrOtherStoresMembers() {
        assertThrows(ResourceNotFoundException.class, () -> service.resetPassword(1L, "MatKhauMoi1"));
        Store other = Store.builder().build();
        other.setId(9L);
        user(4L, Role.STAFF, other);
        assertThrows(ResourceNotFoundException.class, () -> service.resetPassword(4L, "MatKhauMoi1"));
        verify(users, never()).save(any());
    }
}
