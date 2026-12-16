import { login } from "./actions";

export default async function LoginPage({
  searchParams,
}: {
  searchParams: Promise<{ sent?: string; error?: string }>;
}) {
  const params = await searchParams;
  return (
    <div className="min-h-screen flex items-center justify-center px-6">
      <div className="w-full max-w-sm space-y-6">
        <div className="text-center space-y-2">
          <h1 className="font-serif text-4xl text-green">Plant Tracker</h1>
          <p className="text-muted text-sm">Your hydroponic + soil grow journal</p>
        </div>
        {params.sent ? (
          <div className="rounded-lg bg-oat px-4 py-3 text-sm text-charcoal text-center">
            Magic link sent. Check your email.
          </div>
        ) : (
          <form action={login} className="space-y-3">
            <input
              type="email"
              name="email"
              required
              placeholder="you@example.com"
              className="w-full px-4 py-3 bg-white border border-oat rounded-lg focus:outline-none focus:border-green"
            />
            <button
              type="submit"
              className="w-full px-4 py-3 bg-green text-cream rounded-lg font-medium hover:bg-green-soft transition-colors"
            >
              Send magic link
            </button>
            {params.error && <p className="text-terracotta text-sm">{params.error}</p>}
          </form>
        )}
      </div>
    </div>
  );
}
