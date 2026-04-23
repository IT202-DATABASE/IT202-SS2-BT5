
CREATE TABLE WALLETS (
    wallet_id INT AUTO_INCREMENT,          
    user_id INT NOT NULL,                  
    balance DECIMAL(15, 2) DEFAULT 0.00,   
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT pk_wallet PRIMARY KEY (wallet_id),
    CONSTRAINT uq_user_wallet UNIQUE (user_id),       
    CONSTRAINT chk_positive_balance CHECK (balance >= 0) 
);

CREATE TABLE TRANSACTIONS (
    transaction_id VARCHAR(50),            
    wallet_id INT NOT NULL,                
    transaction_type VARCHAR(20) NOT NULL, 
    amount DECIMAL(15, 2) NOT NULL,        
    status VARCHAR(20) DEFAULT 'PENDING',  
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT pk_transaction PRIMARY KEY (transaction_id),
    CONSTRAINT fk_transaction_wallet FOREIGN KEY (wallet_id) REFERENCES WALLETS(wallet_id),
    CONSTRAINT chk_transaction_type CHECK (transaction_type IN ('DEPOSIT', 'WITHDRAW', 'PAYMENT')),
    CONSTRAINT chk_positive_amount CHECK (amount > 0), 
    CONSTRAINT chk_valid_status CHECK (status IN ('PENDING', 'SUCCESS', 'FAILED'))
);