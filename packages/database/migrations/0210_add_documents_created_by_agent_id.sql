ALTER TABLE "documents" ADD COLUMN IF NOT EXISTS "created_by_agent_id" text;--> statement-breakpoint
ALTER TABLE "documents" DROP CONSTRAINT IF EXISTS "documents_created_by_agent_id_agents_id_fk";--> statement-breakpoint
ALTER TABLE "documents" ADD CONSTRAINT "documents_created_by_agent_id_agents_id_fk" FOREIGN KEY ("created_by_agent_id") REFERENCES "public"."agents"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
CREATE INDEX IF NOT EXISTS "documents_created_by_agent_id_idx" ON "documents" USING btree ("created_by_agent_id") WHERE "documents"."created_by_agent_id" is not null;
