import { Nav } from "@/components/nav";
import { createClient } from "@/lib/supabase/server";
import { redirect } from "next/navigation";

export default async function AppLayout({ children }: { children: React.ReactNode }) {
  const supabase = await createClient();
  const { data: { user } } = await supabase.auth.getUser();
  if (!user) redirect("/login");
  return (
    <div className="min-h-screen flex flex-col">
      <Nav />
      <main className="flex-1 px-4 py-6 max-w-3xl mx-auto w-full">{children}</main>
    </div>
  );
}
