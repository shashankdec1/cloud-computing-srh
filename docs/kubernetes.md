# Session 4: Docker and Kubernetes on GKE

## Infrastructure

- Project: cc-shashankbangaru1
- Cluster: freight
- Zone: europe-west3-a
- Node type: e2-standard-4
- Worker nodes: 1
- Container image: generator:v1

## Docker Image Analysis

The largest layer is the Debian base operating
system at 87.7 MB, followed by Python dependencies
at 73.8 MB.

## Self-Healing

The original pod generator-79dd984855-vrs4r was
deleted. Kubernetes automatically created
generator-79dd984855-vbfgr because the Deployment
maintains a desired state of one replica.

## Scaling

The generator was scaled from one to three
replicas and subsequently reduced to one.

## Rolling Update and Rollback

MODE was changed from both to air and RATE from
1 to 5. The original configuration was restored.

## Stretch 1: Batch Job

The Job successfully generated seven days of data:

- Rates: 3192
- Schedules: 284
- Bookings: 259
- Total records: 3735

Files were written to /data/ using emptyDir
storage, which is lost when the pod is deleted.

## Stretch 2: Invalid Image

The image tag was changed to v2 and restored to v1.
The healthy generator resumed operation.
The exact image-pull error was not captured.

## Stretch 3: Memory Exhaustion

Memory request and limit were reduced to 8Mi.

- Termination reason: OOMKilled
- Exit code: 137
- Restart count: 5

Original memory settings:
- Request: 64Mi
- Limit: 128Mi

## Stretch 4: Standard vs Autopilot

For Brightwave Electronics, I would choose GKE
Autopilot if Kubernetes were required because it
reduces node management and operational complexity.

Its suitability for the five-minute freshness
target and $120 monthly budget requires testing.
Cloud Run remains our preferred lightweight
production architecture.

## Pod Status
```text
NAME                         READY   STATUS      RESTARTS   AGE     IP           NODE                             NOMINATED NODE   READINESS GATES
generator-79dd984855-gmqsl   1/1     Running     0          83s     10.28.0.23   gke-freight-main-0909face-33jl   <none>           <none>
generator-batch-68qnd        0/1     Completed   0          8m44s   10.28.0.20   gke-freight-main-0909face-33jl   <none>           <none>
```

## Rollout History
```text
deployment.apps/generator 
REVISION  CHANGE-CAUSE
2         <none>
4         <none>
6         <none>
7         <none>

```
