# Wire Sawing Model

MATLAB programs for evaluating abrasive penetration depth, cutting forces, wire-bow deformation and three-dimensional saw marks.

## Files

| File | Description |
| --- | --- |
| `fit_n_and_area_closest_mean.m` | Penetration-depth calibration, material removal and penetration-depth evaluation |
| `realtime_force.m` | Cutting-condition processing, mean cutting forces and time-dependent forces |
| `wire_bow_sweep_realtime_velocity_HD.m` | Wire-bow deformation, contact region, lateral motion and three-dimensional swept topography |

## Usage

Set the working directory to this folder in MATLAB. Enter the material properties, wire and machine characteristics, operating conditions and calculation data in the corresponding sections of each file according to the actual processing and experimental conditions.

### Penetration depth

Set the feed speed (mm/min), wire speed (m/min), contact length (mm), and corresponding material and wire inputs. Run the penetration-depth calculation.

```matlab
depth = fit_n_and_area_closest_mean();
```

The program can also be called with a specified feed speed, wire speed, calibration data and contact length.

### Cutting forces

Enter the cutting conditions, with one row per condition. Set the corresponding machine inputs and, when a force history is needed, the condition index, duration and time step.

```matlab
force = realtime_force();
```

The output contains the cutting-condition summary, individual case results and time history.

### Three-dimensional saw marks

Set the geometry, cutting conditions and corresponding force results. Enter the motion data and surface coordinates for the selected conditions.

```matlab
result = wire_bow_sweep_realtime_velocity_HD();
```

Surface coordinates are expressed in micrometers. The program organizes the coordinate data, displays the three-dimensional saw mark and returns the surface results.
