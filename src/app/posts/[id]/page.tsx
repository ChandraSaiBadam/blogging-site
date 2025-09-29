"use client";

import { useEffect, useState } from "react";
import { useParams } from "next/navigation";
import { supabase } from "@/lib/supabase";

interface Post {
  id: string;
  title: string;
  content: string;
  user_id: string;
  created_at: string;
}

export default function PostPage() {
  const params = useParams();
  const id = params.id as string;
  const [post, setPost] = useState<Post | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    if (id) {
      fetchPost();
    }
  }, [id]);

  const fetchPost = async () => {
    const { data, error } = await supabase
      .from("posts")
      .select("*")
      .eq("id", id)
      .single();

    if (error) {
      console.error("Error fetching post:", error);
    } else {
      setPost(data);
    }
    setLoading(false);
  };

  if (loading) {
    return <div className="container mx-auto py-8">Loading...</div>;
  }

  if (!post) {
    return <div className="container mx-auto py-8">Post not found.</div>;
  }

  return (
    <div className="container mx-auto py-8 px-4 max-w-4xl">
      <article className="bg-white p-8 rounded-lg shadow-md">
        <h1 className="text-3xl font-bold mb-4">{post.title}</h1>
        <p className="text-gray-800 mb-6">
          By User {post.user_id.slice(0, 8)} on{" "}
          {new Date(post.created_at).toLocaleDateString()}
        </p>
        <div className="prose max-w-none">
          {post.content.split("\n").map((paragraph, index) => (
            <p key={index} className="mb-4 text-gray-900">
              {paragraph}
            </p>
          ))}
        </div>
      </article>
    </div>
  );
}
