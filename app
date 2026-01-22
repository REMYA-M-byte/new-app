import { Link } from "react-router-dom";
import { motion } from "framer-motion";
import { Sparkles, Palette, Truck, Heart } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Layout } from "@/components/layout/Layout";
import { COSTUME_CATEGORIES } from "@/lib/constants";

const containerVariants = {
  hidden: { opacity: 0 },
  visible: {
    opacity: 1,
    transition: { staggerChildren: 0.1 },
  },
};

const itemVariants = {
  hidden: { opacity: 0, y: 20 },
  visible: { opacity: 1, y: 0 },
};

export default function Index() {
  return (
    <Layout>
      {/* Hero Section */}
      <section className="gradient-hero py-16 md:py-24 px-4">
        <div className="container mx-auto text-center">
          <motion.div
            initial={{ opacity: 0, y: 30 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.6 }}
          >
            <span className="inline-flex items-center gap-2 px-4 py-2 rounded-full bg-primary/10 text-primary text-sm font-medium mb-6">
              <Sparkles className="h-4 w-4" />
              Design Your Dream Outfit
            </span>
            
            <h1 className="font-display text-4xl md:text-6xl font-bold text-foreground mb-6 leading-tight">
              Create Custom Costumes
              <br />
              <span className="text-primary">Made Just for You</span>
            </h1>
            
            <p className="text-lg md:text-xl text-muted-foreground max-w-2xl mx-auto mb-8">
              Design stunning sarees, lehengas, kurtis, and more with our intuitive
              customization tools. From fabric to finish, make it uniquely yours.
            </p>
            
            <div className="flex flex-col sm:flex-row gap-4 justify-center">
              <Link to="/categories">
                <Button variant="rose" size="xl">
                  Start Designing
                </Button>
              </Link>
              <Link to="/auth">
                <Button variant="outline" size="xl">
                  Sign In
                </Button>
              </Link>
            </div>
          </motion.div>
        </div>
      </section>

      {/* Features */}
      <section className="py-16 px-4 bg-card">
        <div className="container mx-auto">
          <motion.div
            variants={containerVariants}
            initial="hidden"
            whileInView="visible"
            viewport={{ once: true }}
            className="grid grid-cols-1 md:grid-cols-3 gap-8"
          >
            {[
              {
                icon: Palette,
                title: "Easy Customization",
                description: "Choose fabrics, colors, patterns, and more with simple buttons and dropdowns.",
              },
              {
                icon: Sparkles,
                title: "Creative Tools",
                description: "Add freehand designs, embroidery lines, and motifs to make it truly unique.",
              },
              {
                icon: Truck,
                title: "Fast Delivery",
                description: "Your custom creation delivered to your doorstep within 10-15 business days.",
              },
            ].map((feature) => (
              <motion.div
                key={feature.title}
                variants={itemVariants}
                className="text-center p-8 rounded-2xl bg-background shadow-soft"
              >
                <div className="inline-flex items-center justify-center w-14 h-14 rounded-xl bg-primary/10 text-primary mb-4">
                  <feature.icon className="h-7 w-7" />
                </div>
                <h3 className="font-display text-xl font-semibold mb-2">{feature.title}</h3>
                <p className="text-muted-foreground">{feature.description}</p>
              </motion.div>
            ))}
          </motion.div>
        </div>
      </section>

      {/* Categories */}
      <section className="py-16 px-4">
        <div className="container mx-auto">
          <motion.div
            initial={{ opacity: 0, y: 20 }}
            whileInView={{ opacity: 1, y: 0 }}
            viewport={{ once: true }}
            className="text-center mb-12"
          >
            <h2 className="font-display text-3xl md:text-4xl font-bold mb-4">
              Browse Categories
            </h2>
            <p className="text-muted-foreground max-w-xl mx-auto">
              From traditional sarees to modern dresses, find the perfect canvas for your creativity.
            </p>
          </motion.div>

          <motion.div
            variants={containerVariants}
            initial="hidden"
            whileInView="visible"
            viewport={{ once: true }}
            className="grid grid-cols-2 md:grid-cols-3 gap-4 md:gap-6"
          >
            {COSTUME_CATEGORIES.map((category) => (
              <motion.div key={category.id} variants={itemVariants}>
                <Link to={`/design/${category.id}`}>
                  <div className="group relative overflow-hidden rounded-2xl aspect-[4/5] shadow-soft hover:shadow-card transition-all duration-300">
                    <img 
                      src={category.image} 
                      alt={category.name}
                      className="absolute inset-0 w-full h-full object-cover transition-transform duration-500 group-hover:scale-105"
                    />
                    <div className="absolute inset-0 bg-gradient-to-t from-foreground/70 via-foreground/20 to-transparent" />
                    <div className="absolute bottom-0 left-0 right-0 p-4 md:p-6">
                      <h3 className="font-display text-xl md:text-2xl font-semibold text-card mb-1">
                        {category.name}
                      </h3>
                      <p className="text-card/80 text-sm hidden md:block">
                        {category.description}
                      </p>
                    </div>
                  </div>
                </Link>
              </motion.div>
            ))}
          </motion.div>
        </div>
      </section>

      {/* CTA */}
      <section className="py-16 px-4 gradient-sage">
        <div className="container mx-auto text-center">
          <motion.div
            initial={{ opacity: 0, scale: 0.95 }}
            whileInView={{ opacity: 1, scale: 1 }}
            viewport={{ once: true }}
          >
            <Heart className="h-10 w-10 text-primary mx-auto mb-4" />
            <h2 className="font-display text-3xl md:text-4xl font-bold mb-4">
              Ready to Create Something Beautiful?
            </h2>
            <p className="text-muted-foreground max-w-xl mx-auto mb-8">
              Join thousands of customers who have designed their perfect outfits with us.
            </p>
            <Link to="/categories">
              <Button variant="rose" size="xl">
                Start Your Design Journey
              </Button>
            </Link>
          </motion.div>
        </div>
      </section>
    </Layout>
  );
}
