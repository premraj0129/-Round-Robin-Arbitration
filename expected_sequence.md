# Expected grant sequence and waveform

All four requests remain HIGH: `req = 1111`.

Reset sets the initial priority to requester 0. After reset is released, one requester is granted at a time. On each rising clock edge, the priority moves to the requester after the one just granted.

| Grant order | grant[3:0] | Requester |
|---:|---|---|
| 1 | 0001 | Requester 0 |
| 2 | 0010 | Requester 1 |
| 3 | 0100 | Requester 2 |
| 4 | 1000 | Requester 3 |
| 5 | 0001 | Requester 0 |
| 6 | 0010 | Requester 1 |
| 7 | 0100 | Requester 2 |
| 8 | 1000 | Requester 3 |

In GTKWave, add `clk`, `reset`, `req`, `grant`, and `priority_ptr` to the display. `req` stays at `1111`; `grant` rotates through the four one-hot values.
