"use client";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { Sprout, NotebookPen, Lightbulb } from "lucide-react";

const tabs = [
  { href: "/setups", label: "Setups", Icon: Sprout },
  { href: "/log", label: "Log", Icon: NotebookPen },
  { href: "/insights", label: "Insights", Icon: Lightbulb },
] as const;

export function Nav() {
  const path = usePathname();
  return (
    <nav className="border-b border-oat bg-cream">
      <div className="max-w-3xl mx-auto flex">
        {tabs.map(({ href, label, Icon }) => {
          const active = path.startsWith(href);
          return (
            <Link
              key={href}
              href={href}
              className={`flex-1 flex items-center justify-center gap-2 py-4 text-sm font-medium border-b-2 transition-colors ${
                active ? "border-green text-green" : "border-transparent text-muted hover:text-charcoal"
              }`}
            >
              <Icon size={18} />
              {label}
            </Link>
          );
        })}
      </div>
    </nav>
  );
}
