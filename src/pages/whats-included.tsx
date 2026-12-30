import { Link } from 'react-router-dom'
import { Check } from '@phosphor-icons/react'

import { Button } from '@/components/ui/button'
import { SectionHeading } from '@/components/ui/section-heading'
import { PageHero } from '@/components/layout/page-hero'

/*
 * No prices on this page: the client asked on 29 Dec 2026 not to publish them.
 * Every line below is confirmed by the client, the rental agreement or the site.
 */
const INCLUDED = [
  'Tables and chairs',
  'Private bridal suite',
  'Cleaning',
  '2,600 sq ft climate-controlled indoor hall',
  '12,400 sq ft of outdoor space',
  'On-site parking',
]

const PACKAGES = [
  { name: 'Half-Day Package', hours: '8 hours' },
  { name: 'Full-Day Package', hours: '12 hours' },
]

const QUOTE_DETAILS = [
  'Your preferred date, and a second choice if you have one',
  'The type of event',
  'Your estimated guest count',
  'Half-Day or Full-Day, including time to decorate',
  'Whether you plan to use the hall, the outdoor space or both',
]

const h2 = 'text-[clamp(1.8rem,3.6vw,2.7rem)] leading-[1.12] mb-6'
const body = 'text-[15.5px] font-light leading-[1.85] text-muted'
const link = 'text-brass2 underline decoration-line underline-offset-4 hover:text-brass'

const CheckList = ({ items }: { items: string[] }) => (
  <ul className="m-0 grid list-none grid-cols-1 gap-x-12 p-0 sm:grid-cols-2">
    {items.map((item) => (
      <li key={item} className="flex items-center gap-4 border-b border-line py-[18px]">
        <Check aria-hidden size={16} weight="bold" className="shrink-0 text-brass2" />
        <span className="text-[15px] font-light text-cream">{item}</span>
      </li>
    ))}
  </ul>
)

export const WhatsIncludedPage = () => (
  <div className="page-enter">
    <PageHero
      eyebrow="Plan your day"
      title="What’s Included in Your Venue Rental"
      crumb="What’s Included"
      image="/assets/site/DSC3669-2.jpg"
    />
    <div className="bg-ink px-[clamp(20px,6vw,80px)] py-[clamp(70px,10vw,120px)]">
      <div className="mx-auto grid max-w-[880px] gap-[clamp(56px,8vw,88px)]">
        <section>
          <SectionHeading eyebrow="Every rental" title="What does the rental include?" titleClassName={h2} />
          <p className={`${body} mb-6`}>
            A rental at Infinity at Rio Ranch in Liberty Hill, TX includes tables, chairs, the
            private bridal suite and cleaning. You choose an 8-hour or 12-hour package.
          </p>
          <CheckList items={INCLUDED} />
        </section>

        <section>
          <SectionHeading eyebrow="Rental time" title="How long do you have the venue?" titleClassName={h2} />
          <dl className="m-0 mb-6 grid gap-4 sm:grid-cols-2">
            {PACKAGES.map((p) => (
              <div key={p.name} className="border border-line px-6 py-7">
                <dt className="text-[13px] text-muted">{p.name}</dt>
                <dd className="m-0 mt-2 font-serif text-[34px] leading-none text-cream">{p.hours}</dd>
              </div>
            ))}
          </dl>
          <p className={body}>
            Your hours run as one continuous block. Decorating, the event itself and taking
            decorations down all happen within that time, so allow for setup when you choose.
          </p>
        </section>

        <section>
          <SectionHeading eyebrow="Request a quote" title="What should you send us?" titleClassName={h2} />
          <p className={`${body} mb-6`}>
            Send these details and we’ll reply within one business day to confirm availability
            and prepare your quote.
          </p>
          <CheckList items={QUOTE_DETAILS} />
          <div className="mt-10 flex flex-col gap-4 sm:flex-row">
            <Button asChild variant="brass">
              <Link to="/contact">Request a Quote</Link>
            </Button>
            <Button asChild variant="outline">
              <Link to="/gallery">See the Venue</Link>
            </Button>
          </div>
          <p className={`${body} mt-10`}>
            Comparing venues? Read our guides to{' '}
            <Link className={link} to="/blog/wedding-venue-cost-austin-tx">wedding venue costs in Austin</Link>{' '}
            and{' '}
            <Link className={link} to="/blog/corporate-event-venue-near-austin">choosing a corporate event venue</Link>.
          </p>
        </section>
      </div>
    </div>
  </div>
)
