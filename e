import { Card, CardContent } from "./components/ui/card";
import { Button } from "./components/ui/button";
import { Input } from "./components/ui/input";
import { useState } from "react";

export default function EbookStore() {
  const [email, setEmail] = useState("");

  const books = [
    {
      title: "Business Basics for Beginners",
      description:
        "A step-by-step guide to starting and growing an online business with no money using free tools and AI.",
      price: "$19",
      link: "/checkout/business-basics",
      image:
        "https://via.placeholder.com/400x250.png?text=Business+Basics+for+Beginners",
    },
    {
      title: "Productivity Mastery",
      description:
        "Learn how to use AI and simple systems to double your productivity as a student or entrepreneur.",
      price: "$15",
      link: "/checkout/productivity-mastery",
      image: "https://via.placeholder.com/400x250.png?text=Productivity+Mastery",
    },
  ];

  return (
    <div className="min-h-screen bg-gray-50 p-6">
      <header className="max-w-4xl mx-auto text-center mb-12">
        <h1 className="text-4xl font-bold mb-4">🚀 Digital Success Library</h1>
        <p className="text-gray-600">
          Explore my collection of ebooks designed to help you start, grow, and
          succeed online.
        </p>
      </header>

      <main className="max-w-5xl mx-auto grid grid-cols-1 md:grid-cols-2 gap-6">
        {books.map((book, idx) => (
          <Card key={idx} className="rounded-2xl shadow-md overflow-hidden">
            <img
              src={book.image}
              alt={book.title}
              className="w-full h-48 object-cover"
            />
            <CardContent className="p-4 space-y-3">
              <h2 className="text-xl font-semibold">{book.title}</h2>
              <p className="text-gray-600 text-sm">{book.description}</p>
              <p className="text-lg font-bold">{book.price}</p>
              <Button asChild className="w-full mt-2">
                <a href={book.link}>Buy Now</a>
              </Button>
            </CardContent>
          </Card>
        ))}
      </main>

      <section className="max-w-2xl mx-auto text-center mt-16">
        <h3 className="text-2xl font-semibold mb-2">📩 Join My Newsletter</h3>
        <p className="text-gray-600 mb-4">
          Get updates on new ebooks, free guides, and special discounts.
        </p>
        <form
          action="https://formspree.io/f/your-form-id"
          method="POST"
          className="flex gap-2 justify-center"
        >
          <Input
            type="email"
            name="email"
            placeholder="Enter your email"
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            required
            className="w-64"
          />
          <Button type="submit">Subscribe</Button>
        </form>
      </section>

      <footer className="text-center mt-20 text-gray-500 text-sm">
        © {new Date().getFullYear()} 🚀 Digital Success Library. All rights reserved.
      </footer>
    </div>
  );
}
