-- Create profiles table
CREATE TABLE PROFILES (
    ID UUID REFERENCES AUTH.USERS(ID) ON DELETE CASCADE PRIMARY KEY,
    AVATAR_URL TEXT
);

-- Enable RLS on profiles
ALTER TABLE PROFILES ENABLE ROW LEVEL SECURITY;

-- Create posts table
CREATE TABLE POSTS (
    ID UUID DEFAULT GEN_RANDOM_UUID() PRIMARY KEY,
    USER_ID UUID REFERENCES AUTH.USERS(ID) ON DELETE CASCADE NOT NULL,
    TITLE TEXT NOT NULL,
    CONTENT TEXT NOT NULL,
    CREATED_AT TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
 
    -- UNIQUE(USER_ID) -- Removed: Users can have multiple posts
);

-- Enable RLS on posts
ALTER TABLE POSTS ENABLE ROW LEVEL SECURITY;

-- Policies for profiles
CREATE POLICY "Users can view all profiles" ON PROFILES FOR SELECT USING (TRUE);

CREATE POLICY "Users can update their own profile" ON PROFILES FOR UPDATE USING (AUTH.UID() = ID);

CREATE POLICY "Users can insert their own profile" ON PROFILES FOR INSERT WITH CHECK (AUTH.UID() = ID);

-- Policies for posts
CREATE POLICY "Anyone can view posts" ON POSTS FOR SELECT USING (TRUE);

CREATE POLICY "Users can insert their own post" ON POSTS FOR INSERT WITH CHECK (AUTH.UID() = USER_ID);

CREATE POLICY "Users can update their own post" ON POSTS FOR UPDATE USING (AUTH.UID() = USER_ID);

CREATE POLICY "Users can delete their own post" ON POSTS FOR DELETE USING (AUTH.UID() = USER_ID);

-- Storage bucket for avatars (if needed)
INSERT INTO STORAGE.BUCKETS (
    ID,
    NAME,
    PUBLIC
) VALUES (
    'avatars',
    'avatars',
    TRUE
);

-- Policy for avatars storage
CREATE POLICY "Avatar images are publicly accessible" ON STORAGE.OBJECTS FOR SELECT USING (BUCKET_ID = 'avatars');

CREATE POLICY "Users can upload their own avatar" ON STORAGE.OBJECTS FOR INSERT WITH CHECK (BUCKET_ID = 'avatars' AND AUTH.UID()::TEXT = (STORAGE.FOLDERNAME(NAME))[1]);

CREATE POLICY "Users can update their own avatar" ON STORAGE.OBJECTS FOR UPDATE USING (BUCKET_ID = 'avatars' AND AUTH.UID()::TEXT = (STORAGE.FOLDERNAME(NAME))[1]);

CREATE POLICY "Users can delete their own avatar" ON STORAGE.OBJECTS FOR DELETE USING (BUCKET_ID = 'avatars' AND AUTH.UID()::TEXT = (STORAGE.FOLDERNAME(NAME))[1]);