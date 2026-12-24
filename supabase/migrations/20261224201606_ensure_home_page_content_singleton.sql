-- Preserve custom content from older installs whose only row used another ID.
UPDATE public."HomePageContent"
SET "id" = 'singleton'
WHERE "id" <> 'singleton'
  AND (SELECT count(*) FROM public."HomePageContent") = 1;

-- Fresh deployments need this row even when local demo data is not seeded.
INSERT INTO public."HomePageContent" ("id")
SELECT 'singleton'
WHERE NOT EXISTS (SELECT 1 FROM public."HomePageContent")
ON CONFLICT ("id") DO NOTHING;
