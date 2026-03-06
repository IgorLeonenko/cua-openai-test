class StorefrontCatalog
  Product = Struct.new(
    :slug,
    :name,
    :brand,
    :tagline,
    :category,
    :price,
    :original_price,
    :badge,
    :image,
    :description,
    :formats,
    :palette,
    keyword_init: true
  )

  Showcase = Struct.new(
    :slug,
    :eyebrow,
    :title,
    :summary,
    :callout,
    :metric,
    :metric_label,
    :chip,
    :product_slugs,
    keyword_init: true
  )

  JournalEntry = Struct.new(
    :eyebrow,
    :title,
    :summary,
    :accent,
    keyword_init: true
  )

  class << self
    def nav_sections
      [ "Deals", "Instruments", "Effects", "Bundles", "Studio", "Learn" ]
    end

    def hero_metrics
      [
        { value: "240+", label: "dummy plugins on the shelf" },
        { value: "6", label: "fictional brands merchandised" },
        { value: "24h", label: "refresh rhythm for featured drops" }
      ]
    end

    def deal_strip
      [
        {
          kicker: "Spring Mix Event",
          title: "Polish-ready effect chains",
          summary: "Three fictional mix tools bundled with cleaner hierarchy and faster checkout cues.",
          accent: "Save up to 60%"
        },
        {
          kicker: "48h Spotlight",
          title: "Bedroom studio starter stack",
          summary: "A small, high-clarity set of dummy plugins for sketching hooks, drums, and space.",
          accent: "Starts at $29"
        },
        {
          kicker: "For Sound Designers",
          title: "Texture-heavy cinematic picks",
          summary: "More editorial curation, less clutter: the thing the reference site hints at but never commits to.",
          accent: "New this week"
        }
      ]
    end

    def categories
      [
        { key: "all", name: "All shelves", blurb: "Every dummy listing in the first release." },
        { key: "instruments", name: "Instruments", blurb: "Melodic tools, bass engines, and hybrid keys." },
        { key: "effects", name: "Effects", blurb: "Color, movement, and texture without menu fatigue." },
        { key: "drums", name: "Drums", blurb: "Kits and transient-first rhythm design." },
        { key: "mixing", name: "Mix tools", blurb: "Space, glue, and final-pass polish." }
      ]
    end

    def brands
      [
        "Northline Audio",
        "Airform",
        "Gridform",
        "Polar Circuit",
        "Massline",
        "Velvet Circuit",
        "Bloom Logic",
        "Circuit Bloom",
        "Luma Forge",
        "Monarch DSP"
      ]
    end

    def products
      @products ||= [
        Product.new(
          slug: "aurora-keys",
          name: "Aurora Keys",
          brand: "Polar Circuit",
          tagline: "Glassy mallets, e-pianos, and bloom-heavy top notes.",
          category: "instruments",
          price: 79,
          original_price: 129,
          badge: "New",
          image: "products/aurora-keys.svg",
          description: "MPE-ready hybrid keys with a cinematic attack layer and tactile macro controls.",
          formats: "AU / VST3 / AAX",
          palette: "Sunrise coral"
        ),
        Product.new(
          slug: "subline-mono",
          name: "Subline Mono",
          brand: "Massline",
          tagline: "Dense low-end mono synth with live-friendly performance lanes.",
          category: "instruments",
          price: 59,
          original_price: 99,
          badge: "Top seller",
          image: "products/subline-mono.svg",
          description: "Tight envelopes and movement lanes for club basslines without the usual click-hunting.",
          formats: "AU / VST3 / CLAP",
          palette: "Infra blue"
        ),
        Product.new(
          slug: "drift-tape",
          name: "Drift Tape",
          brand: "Velvet Circuit",
          tagline: "Wow, flutter, and harmonic dust in a restrained interface.",
          category: "effects",
          price: 39,
          original_price: 69,
          badge: "Analog",
          image: "products/drift-tape.svg",
          description: "A tape color box built for subtle drag, slow bends, and mix-safe saturation.",
          formats: "AU / VST3",
          palette: "Mulberry dusk"
        ),
        Product.new(
          slug: "room-canvas",
          name: "Room Canvas",
          brand: "Northline Audio",
          tagline: "Depth designer for small rooms, plates, halls, and edge blur.",
          category: "mixing",
          price: 49,
          original_price: 79,
          badge: "Spatial",
          image: "products/room-canvas.svg",
          description: "Quick room placement with visual damping maps and mono-safe reflections.",
          formats: "AU / VST3 / AAX",
          palette: "Cloud silver"
        ),
        Product.new(
          slug: "pulse-foundry",
          name: "Pulse Foundry",
          brand: "Gridform",
          tagline: "Drum kit builder with punch layers, broken loops, and snap tools.",
          category: "drums",
          price: 79,
          original_price: 129,
          badge: "Bundle",
          image: "products/pulse-foundry.svg",
          description: "Layered kicks, swung hats, and transient shapers tuned for quick momentum.",
          formats: "AU / VST3 / Standalone",
          palette: "Acid lime"
        ),
        Product.new(
          slug: "glass-chorus",
          name: "Glass Chorus",
          brand: "Airform",
          tagline: "A wide-but-clean chorus for guitars, vocals, pads, and bus sweetening.",
          category: "effects",
          price: 29,
          original_price: 49,
          badge: "Dreamy",
          image: "products/glass-chorus.svg",
          description: "Silky modulation with stereo drift control and a deliberately uncluttered surface.",
          formats: "AU / VST3",
          palette: "Rose glow"
        ),
        Product.new(
          slug: "phase-garden",
          name: "Phase Garden",
          brand: "Bloom Logic",
          tagline: "Granular beds and playable motion textures for score-first writing.",
          category: "instruments",
          price: 69,
          original_price: 119,
          badge: "Cinematic",
          image: "products/phase-garden.svg",
          description: "Animated pads, stretched attacks, and gesture-based modulation scenes.",
          formats: "AU / VST3 / AAX",
          palette: "Nebula violet"
        ),
        Product.new(
          slug: "glue-press",
          name: "Glue Press",
          brand: "Northline Audio",
          tagline: "Bus compressor with spectral sidechain and fast A/B workflow.",
          category: "mixing",
          price: 45,
          original_price: 75,
          badge: "Essential",
          image: "products/glue-press.svg",
          description: "Soft-knee compression built to sit on drums, synth stacks, and full mix stems.",
          formats: "AU / VST3 / AAX",
          palette: "Studio amber"
        ),
        Product.new(
          slug: "prism-delay",
          name: "Prism Delay",
          brand: "Luma Forge",
          tagline: "Tempo-synced echoes with ducking bloom and clean stereo throws.",
          category: "effects",
          price: 35,
          original_price: 59,
          badge: "Delay",
          image: "products/prism-delay.svg",
          description: "A rhythmic delay box for vocal throws, synth tails, and soft dub movement that stays clear in dense mixes.",
          formats: "AU / VST3 / AAX",
          palette: "Sea glass"
        ),
        Product.new(
          slug: "atlas-bass",
          name: "Atlas Bass",
          brand: "Monarch DSP",
          tagline: "Elastic bass instrument for hooks, glides, and low-end control.",
          category: "instruments",
          price: 65,
          original_price: 109,
          badge: "Bass",
          image: "products/atlas-bass.svg",
          description: "A performance-first bass synth with slide macros, layered grit, and a quicker route to modern pop and club basslines.",
          formats: "AU / VST3 / CLAP",
          palette: "Molten steel"
        ),
        Product.new(
          slug: "transient-thread",
          name: "Transient Thread",
          brand: "Gridform",
          tagline: "Punch sculptor for kicks, snares, loops, and room mics.",
          category: "drums",
          price: 31,
          original_price: 55,
          badge: "Punch",
          image: "products/transient-thread.svg",
          description: "Fast attack shaping with parallel snap control for drum buses, single hits, and chopped percussion loops.",
          formats: "AU / VST3",
          palette: "Signal red"
        ),
        Product.new(
          slug: "stereo-tide",
          name: "Stereo Tide",
          brand: "Circuit Bloom",
          tagline: "Width controller with mono-safe bloom and focus lanes.",
          category: "mixing",
          price: 42,
          original_price: 72,
          badge: "Width",
          image: "products/stereo-tide.svg",
          description: "A mix finisher for widening pads, tucking verses inward, and automating stereo spread without losing the center.",
          formats: "AU / VST3 / AAX",
          palette: "Tidal teal"
        )
      ]
    end

    def showcases
      @showcases ||= [
        Showcase.new(
          slug: "starter-stack",
          eyebrow: "Curated stack",
          title: "Starter stack for first serious releases",
          summary: "A restrained four-pack for writing hooks, shaping drums, and getting a mix 80% over the line without browsing fatigue.",
          callout: "Built for small rooms, small budgets, and fast momentum.",
          metric: "4 plugins",
          metric_label: "under $200",
          chip: "Low lift",
          product_slugs: %w[aurora-keys transient-thread drift-tape room-canvas]
        ),
        Showcase.new(
          slug: "club-pressure",
          eyebrow: "Editorial pick",
          title: "Club pressure without the harsh top end",
          summary: "Bass-first, transient-aware, and tuned for big systems: a dummy collection aimed at house, techno, and melodic club records.",
          callout: "If the hook needs weight and width, start here.",
          metric: "118 BPM",
          metric_label: "demo floor-ready",
          chip: "Peak hour",
          product_slugs: %w[atlas-bass pulse-foundry glass-chorus glue-press]
        ),
        Showcase.new(
          slug: "cinematic-space",
          eyebrow: "Sound design",
          title: "Cinematic spaces with less menu spelunking",
          summary: "Textures, long tails, and motion-focused layers assembled like a magazine edit instead of a warehouse shelf.",
          callout: "The modernization is mostly about curation discipline.",
          metric: "3 moods",
          metric_label: "from soft bloom to tension",
          chip: "Wide frame",
          product_slugs: %w[phase-garden room-canvas prism-delay aurora-keys]
        ),
        Showcase.new(
          slug: "mix-finish",
          eyebrow: "Finish pass",
          title: "Mix polish for releases that need a cleaner last mile",
          summary: "Transient focus, stereo control, glue, and musical delay assembled for quick final passes instead of endless second-guessing.",
          callout: "Built for rough mixes that are close, but not confidently done.",
          metric: "12 min",
          metric_label: "average finish pass",
          chip: "Mix desk",
          product_slugs: %w[glue-press stereo-tide prism-delay transient-thread]
        )
      ]
    end

    def journal_entries
      [
        JournalEntry.new(
          eyebrow: "Workflow note",
          title: "Merchandising by intent, not by taxonomy",
          summary: "The reference site proves there is demand. This version makes the browsing path sharper by surfacing why a plugin matters before every technical detail.",
          accent: "linear-gradient(135deg, rgba(255,122,69,0.22), rgba(255,143,195,0.18))"
        ),
        JournalEntry.new(
          eyebrow: "UX direction",
          title: "Fewer columns, stronger cards, better mobile rhythm",
          summary: "This pass pushes bigger imagery, calmer spacing, and clearer focus states so the page feels premium instead of inventory-heavy.",
          accent: "linear-gradient(135deg, rgba(69,198,255,0.18), rgba(205,240,106,0.2))"
        ),
        JournalEntry.new(
          eyebrow: "Tech stack",
          title: "Turbo for curated swaps, Stimulus for tactile browsing",
          summary: "The page stays server-rendered, but the interaction model feels current: frame swaps for editorial modules and lightweight client logic for filtering and cart cues.",
          accent: "linear-gradient(135deg, rgba(205,240,106,0.22), rgba(255,122,69,0.16))"
        )
      ]
    end

    def showcase(slug)
      showcases.find { |item| item.slug == slug } || showcases.first
    end

    def product(slug)
      products.find { |item| item.slug == slug }
    end

    def products_for_showcase(showcase)
      showcase.product_slugs.filter_map { |slug| product(slug) }
    end
  end
end
