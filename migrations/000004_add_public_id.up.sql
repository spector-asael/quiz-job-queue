-- uuidv4() produces random values
        ALTER TABLE jobs
    ADD COLUMN public_id UUID NOT NULL UNIQUE DEFAULT uuidv4();
