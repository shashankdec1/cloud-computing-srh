# Session 5: Kafka on GKE

## Infrastructure

- Project: cc-shashankbangaru1
- Customer: Brightwave Electronics (SHP03)
- Kafka brokers: 3
- Persistent storage: 30 GiB
- Generator image: v2
- Topic: ocean-events
- Partitions: 3
- Replication factor: 3
- Minimum in-sync replicas: 2
- Retention: 30 days

## Shipment Partitioning

Shipment LIVE-SHP04-e6d3ea-000029 produced
BOOKED and GATE_IN events on partition 0,
at offsets 0 and 3 respectively.

Kafka uses the shipment ID as the message key,
keeping events for the same shipment in order
within a partition.

## Consumer Groups and Lag

The ops-dashboard group consumed 50 events.
Total lag increased from 145 to 227 while
the producer continued writing events.

## Broker Failure

Broker 1 was deleted. Broker 2 became the
leader of partition 0. The remaining two
in-sync replicas satisfied the minimum
replica requirement.

The producer continued running, and Strimzi
automatically recreated the failed broker
in approximately 31 seconds.

## Event Replay

The ops-dashboard offsets were reset to zero.
The total lag after resetting was 984 events.
The time-based reset using PT10M also succeeded.

## Stretch 1: Two Brokers Down

Kafka rejected writes with:

NotEnoughReplicasException

This protects data durability by refusing
writes when fewer than two in-sync replicas
are available.

## Stretch 2: Compacted Topic

Topic: shipment-status
cleanup.policy=compact
min.insync.replicas=2

The operations dashboard can reconstruct the
latest shipment status using the retained
latest value for each shipment key.

## Stretch 3: Increasing Partitions

Key    Before    After
SHP01  2         5
SHP02  2         2
SHP03  2         5
SHP04  2         2
SHP05  2         5

Three of five keys changed partitions.
Increasing partitions can disrupt ordering
for existing keys because Kafka guarantees
ordering only within a partition.

## Stretch 4: Managed vs Self-run Kafka

Self-managed Kafka provides greater control
but requires infrastructure management,
monitoring and maintenance.

Managed Kafka reduces operational effort
but introduces managed service costs.

For Brightwave Electronics, managed Kafka
would require evaluation against the $120
monthly budget and five-minute freshness
target. Our lightweight Pub/Sub and Cloud Run
Kappa architecture remains preferable for
the expected low-volume workload.


## Evidence: broker-down

```text
Topic: ocean-events	TopicId: Mzkr-0TaQLCVJIrx4owtWQ	PartitionCount: 3	ReplicationFactor: 3	Configs: min.insync.replicas=2,retention.ms=2592000000
	Topic: ocean-events	Partition: 0	Leader: 2	Replicas: 1,2,0	Isr: 2,0	Elr: 	LastKnownElr: 
	Topic: ocean-events	Partition: 1	Leader: 2	Replicas: 2,0,1	Isr: 2,0	Elr: 	LastKnownElr: 
	Topic: ocean-events	Partition: 2	Leader: 0	Replicas: 0,1,2	Isr: 0,2	Elr: 	LastKnownElr: 
```

## Evidence: broker-recovered

Evidence file unavailable.

## Evidence: offsets-before

```text

GROUP           TOPIC           PARTITION  CURRENT-OFFSET  LOG-END-OFFSET  LAG             CONSUMER-ID     HOST            CLIENT-ID
ops-dashboard   ocean-events    0          50              289             239             -               -               -
ops-dashboard   ocean-events    1          0               275             275             -               -               -
ops-dashboard   ocean-events    2          0               352             352             -               -               -
```

## Evidence: offsets-after

```text

GROUP           TOPIC           PARTITION  CURRENT-OFFSET  LOG-END-OFFSET  LAG             CONSUMER-ID     HOST            CLIENT-ID
ops-dashboard   ocean-events    0          0               309             309             -               -               -
ops-dashboard   ocean-events    1          0               300             300             -               -               -
ops-dashboard   ocean-events    2          0               375             375             -               -               -
```

## Evidence: two-brokers-down

```text
Warning: --producer-property is deprecated and will be removed in a future version. Use --command-property instead.
[2026-12-15 03:09:50,121] WARN [Producer clientId=console-producer] Bootstrap broker freight-kafka-bootstrap:9092 (id: -1 rack: null isFenced: false) disconnected (org.apache.kafka.clients.NetworkClient)
[2026-12-15 03:09:51,488] WARN [Producer clientId=console-producer] Got error produce response with correlation id 5 on topic-partition ocean-events-0, retrying (2 attempts left). Error: NOT_ENOUGH_REPLICAS (org.apache.kafka.clients.producer.internals.Sender)
[2026-12-15 03:09:51,580] WARN [Producer clientId=console-producer] Got error produce response with correlation id 6 on topic-partition ocean-events-0, retrying (1 attempts left). Error: NOT_ENOUGH_REPLICAS (org.apache.kafka.clients.producer.internals.Sender)
[2026-12-15 03:09:51,819] WARN [Producer clientId=console-producer] Got error produce response with correlation id 7 on topic-partition ocean-events-0, retrying (0 attempts left). Error: NOT_ENOUGH_REPLICAS (org.apache.kafka.clients.producer.internals.Sender)
[2026-12-15 03:09:52,291] ERROR Error when sending message to topic ocean-events with key: null, value: 4 bytes with error: (org.apache.kafka.clients.producer.internals.ErrorLoggingCallback)
org.apache.kafka.common.errors.NotEnoughReplicasException: Messages are rejected since there are fewer in-sync replicas than required.
```

## Evidence: partitions-after

```text
Option --property is deprecated and will be removed in a future version. Use --formatter-property instead.
Partition:5	SHP01	DELIVERED
Partition:5	SHP03	DELIVERED
Partition:5	SHP05	DELIVERED
Partition:5	SHP01	BOOKED
Partition:5	SHP03	BOOKED
Partition:5	SHP05	BOOKED
Partition:5	SHP01	DELIVERED
Partition:5	SHP03	DELIVERED
Partition:5	SHP05	DELIVERED
Partition:2	SHP01	BOOKED
```

## Executive Report Consumer Group

```text

Consumer group 'exec-report' has no active members.

GROUP           TOPIC           PARTITION  CURRENT-OFFSET  LOG-END-OFFSET  LAG             CONSUMER-ID     HOST            CLIENT-ID
exec-report     ocean-events    0          0               806             806             -               -               -
exec-report     ocean-events    1          0               841             841             -               -               -
exec-report     ocean-events    2          20              917             897             -               -               -
```
