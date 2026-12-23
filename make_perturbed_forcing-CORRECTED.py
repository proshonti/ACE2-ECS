import os
import glob
import numpy as np
import xarray as xr


FORCING_DIR = "/work/gg0304/g260239/datasets/ACE2/COMPLETEFORCING"
OUTPUT_DIR = "/work/gg0304/g260239/datasets/ACE2/COMPLETEFORCING_LANINA_CORRECTED"
ANOMALY_FILE = (
    "/work/gg0304/g260239/datasets/era5/temp/ecs/"
    "lanina_composite_sst_anomaly.nc")

os.makedirs(OUTPUT_DIR, exist_ok=True)

anom = xr.open_dataset(ANOMALY_FILE)["var34"]

rename_dict = {}

if "lat" in anom.coords:
    rename_dict["lat"] = "latitude"

if "lon" in anom.coords:
    rename_dict["lon"] = "longitude"

anom = anom.rename(rename_dict)

forcing_files = sorted(glob.glob(f"{FORCING_DIR}/forcing_*.nc"))

print(f"Found {len(forcing_files)} forcing files")

for forcing_file in forcing_files:

    fname = os.path.basename(forcing_file)
    output_file = os.path.join(OUTPUT_DIR, fname)

    print(f"Processing {fname}")

    with xr.open_dataset(forcing_file) as ds:

        anom_interp = anom.interp(
            latitude=ds.latitude,
            longitude=ds.longitude,
            method="linear",
        )

        # Apply anomaly in November

        november_mask = ds.time.dt.month == 11

        ds_new = ds.copy()

        ds_new["surface_temperature"] = xr.where(
            november_mask,
            ds["surface_temperature"] + anom_interp,
            ds["surface_temperature"],
        )


        for v in ds_new.data_vars:
            if np.issubdtype(ds_new[v].dtype, np.floating):
                ds_new[v] = ds_new[v].astype("float32")

        encoding = {
            v: {"dtype": "float32"}
            for v in ds_new.data_vars
            if np.issubdtype(ds_new[v].dtype, np.floating)
        }


        ds_new.to_netcdf(
            output_file,
            encoding=encoding,
        )

    print(f"Saved: {output_file}")

print("Done.")