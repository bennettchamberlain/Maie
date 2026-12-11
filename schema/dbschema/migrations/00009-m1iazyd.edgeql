CREATE MIGRATION m1iazydk5lmxdfswobgjfixkmek4eazyqbxlqymovjmdtwdifodrya
    ONTO m15aqpckrejgg5xr6zq55owzjgqeqth2ai73mj3doye6jyuih3hl7q
{
  CREATE SCALAR TYPE default::MemoryOrigin EXTENDING enum<owner, agent, tool, web, connector, system>;
  CREATE SCALAR TYPE default::MemoryTier EXTENDING enum<instruction, curated, episodic, prospective, review>;
  CREATE SCALAR TYPE default::RecordStatus EXTENDING enum<proposed, active, rejected>;
  ALTER TYPE default::ChatSession {
      CREATE REQUIRED PROPERTY compacted_through_seq: std::int32 {
          SET default := 0;
      };
      CREATE PROPERTY compaction: std::str;
  };
  ALTER TYPE default::Document {
      CREATE PROPERTY last_opened_at: std::datetime;
      CREATE REQUIRED PROPERTY use_count: std::int32 {
          SET default := 0;
      };
  };
  CREATE TYPE default::HarnessProposal EXTENDING default::Owned {
      ALTER PROPERTY data_class {
          SET default := 'harness';
          SET OWNED;
          SET REQUIRED;
          SET TYPE std::str;
      };
      ALTER PROPERTY sensitive {
          SET default := true;
          SET OWNED;
          SET REQUIRED;
          SET TYPE std::bool;
      };
      CREATE REQUIRED PROPERTY status: default::RecordStatus {
          SET default := (default::RecordStatus.proposed);
      };
      CREATE INDEX ON ((.owner, .status));
      CREATE LINK session: default::ChatSession {
          ON TARGET DELETE ALLOW;
      };
      CREATE PROPERTY score: std::int32;
      CREATE REQUIRED PROPERTY wording: std::str;
  };
  ALTER TYPE default::MemoryItem {
      CREATE LINK promoted_to: default::MemoryItem {
          ON TARGET DELETE ALLOW;
      };
      CREATE REQUIRED PROPERTY origin: default::MemoryOrigin {
          SET default := (default::MemoryOrigin.agent);
      };
      CREATE REQUIRED PROPERTY query_count: std::int32 {
          SET default := 0;
      };
      CREATE REQUIRED PROPERTY recall_count: std::int32 {
          SET default := 0;
      };
      CREATE REQUIRED PROPERTY status: default::RecordStatus {
          SET default := (default::RecordStatus.active);
      };
      CREATE REQUIRED PROPERTY tier: default::MemoryTier {
          SET default := (default::MemoryTier.episodic);
      };
  };
  CREATE TYPE default::Skill EXTENDING default::Owned {
      ALTER PROPERTY data_class {
          SET default := 'skill';
          SET OWNED;
          SET REQUIRED;
          SET TYPE std::str;
      };
      ALTER PROPERTY sensitive {
          SET default := true;
          SET OWNED;
          SET REQUIRED;
          SET TYPE std::bool;
      };
      CREATE REQUIRED PROPERTY name: std::str;
      CREATE CONSTRAINT std::exclusive ON ((.owner, .name));
      CREATE LINK source: default::ChatMessage {
          ON TARGET DELETE ALLOW;
      };
      CREATE REQUIRED PROPERTY body: std::str;
      CREATE REQUIRED PROPERTY status: default::RecordStatus {
          SET default := (default::RecordStatus.proposed);
      };
  };
  CREATE TYPE default::StandingIntent EXTENDING default::Owned {
      ALTER PROPERTY data_class {
          SET default := 'intent';
          SET OWNED;
          SET REQUIRED;
          SET TYPE std::str;
      };
      ALTER PROPERTY sensitive {
          SET default := true;
          SET OWNED;
          SET REQUIRED;
          SET TYPE std::bool;
      };
      CREATE REQUIRED PROPERTY status: default::RecordStatus {
          SET default := (default::RecordStatus.active);
      };
      CREATE INDEX ON ((.owner, .status));
      CREATE REQUIRED PROPERTY instruction: std::str;
      CREATE REQUIRED PROPERTY phrase: std::str;
  };
  CREATE TYPE default::WorkRun EXTENDING default::Owned {
      ALTER PROPERTY data_class {
          SET default := 'work';
          SET OWNED;
          SET REQUIRED;
          SET TYPE std::str;
      };
      ALTER PROPERTY sensitive {
          SET default := true;
          SET OWNED;
          SET REQUIRED;
          SET TYPE std::bool;
      };
      CREATE INDEX ON ((.owner, .created_at));
      CREATE REQUIRED PROPERTY goal: std::str;
      CREATE PROPERTY result: std::str;
      CREATE REQUIRED PROPERTY state: default::JobState {
          SET default := (default::JobState.created);
      };
      CREATE REQUIRED PROPERTY toolset: std::str {
          SET default := 'work';
      };
  };
};
