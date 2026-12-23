# System Identification & PID Tuning of a Process Control Plant

**[Interactive simulation](https://uchiha05134.github.io/Uchiha05134/projects/system-id.html)**

Coursework project for **Industrial Process Control (EE-452)**, GIK Institute of Engineering
Sciences & Technology — Muhammad Ahmed Shakeel (2020269), submitted to Dr. Dur-e-Zehra.
Individual project.

## Problem

Given the continuous-time plant transfer function

```
G(s) = K / [s(s + 2)(s + 30)]
```

1. **(a)** Apply a unit step input in Simulink and analyze the open-loop response.
2. **(b)** From the logged input/output data, estimate the parameters of a discrete-time (DT)
   linear model `y[k] = a1*y[k-1] + b0*u[k] + b1*u[k-1]` at a 100 Hz sampling rate, using
   least squares.
3. **(c)** Convert the estimated DT model to a continuous-time (CT) model (Tustin
   approximation).
4. **(d)** Simulate the estimated CT model and justify why a 2nd-order plant is well
   approximated by this reduced model.
5. **(e)** Design and tune a PID controller for the estimated plant using the
   Ziegler–Nichols method, and evaluate the closed-loop step response.

Full write-up, derivations, and analysis are in
[`docs/EE452_Project_Report.pdf`](docs/EE452_Project_Report.pdf).

## Approach & results

- **(a) Open-loop response** — `matlab/part_a_open_loop_response.m` with
  `simulink/part_a_open_loop_model.slx` logs the plant's step response, which settles to a
  steady-state value just under 0.02 within a few seconds (fast, non-oscillatory).

  ![Open-loop response](images/part_a_open_loop_response.jpg)

- **(b) Least-squares system identification** — `matlab/part_b_least_squares_identification.m`
  (with `simulink/part_b_data_logging_model.slx` to capture the I/O data) builds the regressor
  matrix from current/previous input and output samples and solves the normal equations for
  the DT model. Estimated parameters: `a1 = 0.8581`, `b0 = b1 = 0.0011`. The identified model's
  output tracks the actual plant output closely:

  ![Least-squares fit](images/part_b_least_squares_fit.jpg)

- **(c) DT → CT conversion** — `matlab/part_c_dt_to_ct_conversion.m` converts the discrete model
  (Ts = 0.01 s) to continuous time via Tustin's method, giving
  `G_est(s) = (0.001608 s + 0.152) / (s + 15.27)`.

- **(d) Model validation** — `matlab/part_d_ct_model_simulation.m` simulates the estimated
  first-order-plus-zero model's step and impulse response and compares its behavior to the
  original 3rd-order plant, justifying the reduced-order approximation from the dominant-pole
  and zero-location analysis (see report for the full argument).

  ![CT model step response](images/part_d_ct_step_response.jpg)

- **(e) Ziegler–Nichols PID tuning** — `matlab/part_e1_ultimate_gain_search.m` sweeps
  proportional gain to search for the ultimate gain `Ku` and period `Pu`; the report's account
  used an assumed `Ku = 10`, `Pu = 0.3 s`, giving Ziegler–Nichols PID parameters
  `Kp = 6`, `Ti = 0.15`, `Td = 0.0375` (→ `Ki = 40`, `Kd = 0.225`).
  `matlab/part_e2_pid_ziegler_nichols.m` builds the tuned PID controller with MATLAB's `pid()`
  and simulates the closed-loop step response: zero overshoot, no steady-state error, at the
  cost of a fairly conservative (slower) rise/settling time — a deliberately stability-first
  tuning rather than a fast one.

  ![PID closed-loop response](images/part_e2_pid_closed_loop_response.jpg)

## Repository contents

```
docs/       Full project report (PDF)
simulink/   Simulink models used to generate the open-loop and logged step-response data
matlab/     One script per part (a-e) of the project, in order
images/     Output plots referenced above
```
