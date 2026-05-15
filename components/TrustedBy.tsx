// components/TrustedBy.tsx
"use client";

import { motion } from "framer-motion";

const companies = [
  {
    name: "Amazon",
    logo: "https://lh3.googleusercontent.com/aida-public/AB6AXuDxbLK8c_9lX0XAz9cwD5VVoatOEvQS9LF4jMgM82DrDKnBFEofBB08sJr7LrUwK88on-58Icl7-s1KjboR0NXaML89-zFiPixdoDgIqyrScmLkSuEuz9CzAmS3CWjhDcuihtyHXicpSegl41Z-ZNAikMter_0jaflRRgMReFbX50Wxt2Y8y9NNtmUr_A1t7bYPKr7DhwKCl1Yt62srNrUbcaqF5oZXYTQq2Pst01tC12yb4xRnQmZWu_JUOBWaIUNsn__KH6o1YqXM",
  },
  {
    name: "Google",
    logo: "https://lh3.googleusercontent.com/aida-public/AB6AXuAUNpFmjzVK2lgmUS7VbElkFwX11uyC1NMDODvpEFNa6JFYgn_T53B9hkk2Wj-3d69WDSRWVP1ZM_ehQi8r_Y32safKgerbcOUNy-_mWIhgPl7H9APIunDl3zFzuY5fDG-NjAKEYjOsLT6IFIjB9thepTKxH8FNBWSoxcWE2PnRTnOVwKzDLOG-q69FpOYf3ikZeNpOLTHnQL55tdakafE82htPdekAfAFGhp-mIhs8p8JYDcMrtUnh8woI02A2NW6e4nylAE1RxtGL",
  },
  {
    name: "Microsoft",
    logo: "https://lh3.googleusercontent.com/aida-public/AB6AXuBim_om-2U_4A7dJr1cf-d1oxoMsw4nNkvWcDQuTRPgngQVIxpkLOxsScHD_ehMDoY6UAbY9mfHRQhd0UiOAq9iCXc2FnfW1Yi5p9mzRs9H-n_s9C0dqp8SM7EBqT10i4OtrGt8bGpl5B6rGHs2imM55XAHvP0XHsq4uqMPM1SCsye4ZhkPFbBJNmEO10BYzwbsBLNivAIo1v6tImbiK6t5-9C3uxW4MeClpE0LaoFIbRId3oV6ge3JRkceXZI4O_VKSsrItdzfWeAn",
  },
  {
    name: "Meta",
    logo: "https://lh3.googleusercontent.com/aida-public/AB6AXuCw_Br7TBXOeknrj5kVClBRLqEaNQ2Z-_0VXOS2H1dOokpoMvYJn5GYW2Hla5Ab8nwxL08yKzctuHN8jA_WbjaI7SSd1Pcd5wl0ktv9Y-0b2cANBR49AI897_7LiAXqGUyxbNE7gupTuVmxrL0II4w-icSnmnbEARNj5uSIEtDTYcDhxLEaWSS6GcAHjBGUpjZxkA7PxAwJ0tIxTuYO-nsLh23wsROIAfLTYGtTfOnJNIHPf5BKK7X8LytabdUkAnwySOZdXwKVpBvB",
  },
  {
    name: "Netflix",
    logo: "https://lh3.googleusercontent.com/aida-public/AB6AXuCKzcHetX3AzzA_1U1kCk1jV0P0zFzhTRBp8BZHoG8xJ4qD7aQcP2kYI1SxR2zV9Okz8fD6fKIjCkB6GLPfKmMpyl_QQ8LrjeWNjNcl9rl3CQrASGKb9j2p7QlrivVw64SkY4YQdyTRzFYCUHjiB7PPnNSp6D8pFvZ8W7N-mcNgGH3dZ6b4DT4PPrfjBjU_azgPr7pGiFQ7XoZU1L7gN6U6OJfYr5TdITWlL3zkjscB4zPTXq48CLF3E6q4RYkzU4eh7BTpK-tJText",
  },
];

export default function TrustedBy() {
  return (
    <section className="py-xl border-y border-white/5 bg-surface-container-lowest/50">
      <div className="max-w-container_max_width mx-auto px-gutter">
        <p className="text-center text-on-surface-variant font-label-caps text-label-caps mb-lg">
          EMPOWERING CANDIDATES AT
        </p>
        <div className="flex flex-wrap justify-center items-center gap-xl grayscale opacity-40">
          {companies.map((company, index) => (
            <motion.img
              key={company.name}
              initial={{ opacity: 0, y: 20 }}
              whileInView={{ opacity: 1, y: 0 }}
              transition={{ delay: index * 0.1 }}
              viewport={{ once: true }}
              alt={company.name}
              className="h-8 invert"
              src={company.logo}
            />
          ))}
        </div>
      </div>
    </section>
  );
}
