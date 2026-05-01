CREATE DATABASE ryoukoso_db
DEFAULT CHARACTER SET utf8mb4 
DEFAULT COLLATE utf8mb4_unicode_ci;

USE ryoukoso_db;

CREATE TABLE `user` (
  `id` bigint PRIMARY KEY auto_increment,
  `email` varchar(255) NOT NULL,
  `user_id` varchar(100) NOT NULL unique,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `nickname` varchar(50) NOT NULL,
  `birthdate` date NOT NULL,
  `social_id` varchar(255),
  `gender` varchar(20) NOT NULL,
  `role` varchar(255) DEFAULT 'USER',
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 성향
CREATE TABLE `preference` (
  `pref_id` bigint PRIMARY KEY auto_increment,
  `id` bigint NOT NULL,
  `duration` integer NOT NULL,
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 성향 키워드 값
CREATE TABLE `pref_keyword` (
  `keyword_id` bigint PRIMARY KEY AUTO_INCREMENT,
  `pref_id` bigint NOT NULL,   
  `category` varchar(50) NOT NULL, 
  `keyword_value` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 여행지 추천
CREATE TABLE `recommend` (
  `place_id` bigint PRIMARY KEY auto_increment,
  `pref_id` bigint NOT NULL,
  `place_name` varchar(255) NOT NULL,
  `category` varchar(100) NOT NULL,
  `reason` text NOT NULL,
  `google_place` varchar(255) NOT NULL,
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 여행일정
CREATE TABLE `travelplan` (
  `plan_id` bigint PRIMARY KEY auto_increment,
  `pref_id` bigint NOT NULL,
  `id` bigint NOT NULL,
  `title` varchar(100) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 일정 자세히
CREATE TABLE `plandetail` (
  `detail_id` bigint PRIMARY KEY auto_increment,
  `plan_id` bigint NOT NULL,
  `place_id` bigint NOT NULL,
  `place_name` varchar(255) NOT NULL,
  `visit_day` integer NOT NULL,
  `visit_order` integer NOT NULL,
  `reason` text NOT NULL,
  `google_place` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- 성향은 유저를 참조 (유저 삭제 시 성향 삭제)
ALTER TABLE `preference` 
ADD CONSTRAINT `fk_pref_user` FOREIGN KEY (`id`) REFERENCES `user` (`id`) ON DELETE CASCADE;

-- 성향 키워드는 성향을 참조plandetailplandetail
ALTER TABLE `pref_keyword` 
ADD CONSTRAINT `fk_pref_key` FOREIGN KEY (`pref_id`) REFERENCES `preference` (`pref_id`) ON DELETE CASCADE;

--  추천은 성향을 참조 
ALTER TABLE `recommend` 
ADD CONSTRAINT `fk_rec_pref` FOREIGN KEY (`pref_id`) REFERENCES `preference` (`pref_id`) ON DELETE CASCADE;

--  여행계획은 유저와 성향을 참조 
ALTER TABLE `travelplan` 
ADD CONSTRAINT `fk_plan_user` FOREIGN KEY (`id`) REFERENCES `user` (`id`) ON DELETE CASCADE;

ALTER TABLE `travelplan` 
ADD CONSTRAINT `fk_plan_pref` FOREIGN KEY (`pref_id`) REFERENCES `preference` (`pref_id`) ON DELETE CASCADE;

--  상세일정은 여행계획과 추천장소를 참조
ALTER TABLE `plandetail` 
ADD CONSTRAINT `fk_detail_plan` FOREIGN KEY (`plan_id`) REFERENCES `travelplan` (`plan_id`) ON DELETE CASCADE;

ALTER TABLE `plandetail` 
ADD CONSTRAINT `fk_detail_rec` FOREIGN KEY (`place_id`) REFERENCES `recommend` (`place_id`) ON DELETE CASCADE;
