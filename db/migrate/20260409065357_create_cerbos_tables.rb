class CreateCerbosTables < ActiveRecord::Migration[8.1]
  def change
    connection.execute <<~SQL.squish
      CREATE TABLE if NOT EXISTS policy (
        id BIGINT PRIMARY KEY,
        kind VARCHAR(128) NOT NULL,
        NAME VARCHAR(1024) NOT NULL,
        version VARCHAR(128) NOT NULL,
        SCOPE VARCHAR(512),
        description TEXT,
        disabled BOOLEAN DEFAULT FALSE,
        definition BLOB
      );
    SQL

    connection.execute <<~SQL.squish
      CREATE TABLE if NOT EXISTS policy_dependency (
        policy_id BIGINT NOT NULL,
        dependency_id BIGINT NOT NULL,
        PRIMARY KEY (policy_id, dependency_id),
        FOREIGN KEY (policy_id) REFERENCES policy(id) ON DELETE CASCADE
      );
    SQL

    connection.execute <<~SQL.squish
      CREATE TABLE if NOT EXISTS policy_ancestor (
        policy_id BIGINT NOT NULL,
        ancestor_id BIGINT NOT NULL,
        PRIMARY KEY (policy_id, ancestor_id),
        FOREIGN KEY (policy_id) REFERENCES policy(id) ON DELETE CASCADE
      );
    SQL

    connection.execute <<~SQL.squish
      CREATE TABLE if NOT EXISTS policy_revision (
        revision_id INTEGER AUTO_INCREMENT PRIMARY KEY,
        ACTION ENUM('INSERT', 'UPDATE', 'DELETE'),
        id BIGINT NOT NULL,
        kind VARCHAR(128),
        NAME VARCHAR(1024),
        version VARCHAR(128),
        SCOPE VARCHAR(512),
        description TEXT,
        disabled BOOLEAN,
        definition BLOB,
        update_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
      );
    SQL

    connection.execute <<~SQL.squish
      CREATE TABLE if NOT EXISTS attr_schema_defs (
          id VARCHAR(255) PRIMARY KEY,
          definition JSON
      );
    SQL
  end
end
