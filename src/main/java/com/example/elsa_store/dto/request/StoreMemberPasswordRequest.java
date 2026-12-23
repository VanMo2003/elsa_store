package com.example.elsa_store.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.*;
import lombok.experimental.FieldDefaults;

/** Chủ / quản lý đặt mật khẩu mới cho một nhân sự (nhân sự quên mật khẩu, không có email để tự khôi phục). */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE)
public class StoreMemberPasswordRequest {
    @NotBlank
    @Size(min = 6, max = 100)
    String newPassword;
}
