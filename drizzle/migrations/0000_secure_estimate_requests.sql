CREATE TABLE public.estimate_requests (
 id uuid PRIMARY KEY,
 created_at timestamptz NOT NULL DEFAULT now(),
 project_types text[] NOT NULL,
 property_type text NOT NULL,
 location text NOT NULL,
 project_size text NOT NULL DEFAULT '',
 timeline text NOT NULL,
 description text NOT NULL,
 color_preference text NOT NULL DEFAULT '',
 full_name text NOT NULL,
 phone text NOT NULL,
 email text NOT NULL,
 preferred_contact text NOT NULL,
 notes text NOT NULL DEFAULT '',
 photo_paths text[] NOT NULL DEFAULT '{}',
 consent boolean NOT NULL,
 status text NOT NULL DEFAULT 'new'
);
GRANT ALL ON public.estimate_requests TO service_role;
REVOKE ALL ON public.estimate_requests FROM anon, authenticated;
ALTER TABLE public.estimate_requests ENABLE ROW LEVEL SECURITY;
CREATE INDEX estimate_requests_created_at_idx ON public.estimate_requests(created_at DESC);
COMMENT ON TABLE public.estimate_requests IS 'Private painting inquiries. Public access is limited to validated server submissions; no client read policies.';