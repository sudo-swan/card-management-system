CREATE DATABASE card_management_system;
USE card_management_system;
CREATE TABLE 고객 (
    고객번호      INT           PRIMARY KEY AUTO_INCREMENT,
    이름          VARCHAR(50)   NOT NULL,
    주민등록번호  VARCHAR(14)   NOT NULL UNIQUE,
    전화번호      VARCHAR(20)   NOT NULL,
    주소          VARCHAR(255),
    가입일        DATE          NOT NULL DEFAULT (CURDATE())
);
CREATE TABLE 카드상품 (
    상품번호   INT            PRIMARY KEY AUTO_INCREMENT,
    상품명     VARCHAR(100)   NOT NULL,
    카드분류   VARCHAR(20)    NOT NULL,
    연회비     DECIMAL(12,2)  NOT NULL DEFAULT 0,
    기본한도   DECIMAL(12,2)  NOT NULL
);
CREATE TABLE 카드 (
    카드번호      INT            PRIMARY KEY AUTO_INCREMENT,
    카드한도      DECIMAL(12,2)  NOT NULL,
    현재잔여한도  DECIMAL(12,2)  NOT NULL,
    유효기간      DATE           NOT NULL,
    카드상태      VARCHAR(20)    NOT NULL DEFAULT '정상',
    발급일자      DATE           NOT NULL DEFAULT (CURDATE()),
    고객번호      INT            NOT NULL,
    상품번호      INT            NOT NULL,
    FOREIGN KEY (고객번호) REFERENCES 고객(고객번호),
    FOREIGN KEY (상품번호) REFERENCES 카드상품(상품번호)
);
CREATE TABLE 가맹점 (
    가맹점번호  INT            PRIMARY KEY AUTO_INCREMENT,
    가맹점명    VARCHAR(100)   NOT NULL,
    업종        VARCHAR(50),
    가맹점주소  VARCHAR(255),
    전화번호    VARCHAR(20)
);
CREATE TABLE 결제내역 (
    결제번호    INT            PRIMARY KEY AUTO_INCREMENT,
    결제금액    DECIMAL(12,2)  NOT NULL,
    결제일시    DATETIME       NOT NULL DEFAULT NOW(),
    취소일시    DATETIME,
    결제상태    VARCHAR(20)    NOT NULL DEFAULT '승인',
    할부개월수  INT            NOT NULL DEFAULT 0,
    카드번호    INT            NOT NULL,
    가맹점번호  INT            NOT NULL,
    FOREIGN KEY (카드번호) REFERENCES 카드(카드번호),
    FOREIGN KEY (가맹점번호) REFERENCES 가맹점(가맹점번호)
);
