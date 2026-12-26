# LLM Benchmark Results

## Environment
- Model: qwen2.5:3b
- Container image: ghcr.io/hashemkofahi/ai381-lab3-llm:0c49508
- CPU limit: 2 vCPU
- Memory limit: 4 GiB
- Benchmark requests: 1 per concurrency level
- Maximum generated tokens: 20

## Results

| Concurrency | TTFT median (s) | TTFT worst (s) | Tokens/sec | Cost per 1M tokens |
|---|---:|---:|---:|---|
| 1 | 2.12 | 2.12 | 1.7 | N/A |
| 4 | 0.90 | 0.90 | 1.9 | N/A |

## Notes
- Benchmark completed successfully.
- Cost is N/A because the benchmark ran locally.
- Results use one request per concurrency level and should not be interpreted as a full load test.
