### Commands for basic operations and rapid usage

1. Create Kind cluster:
```
make cluster
```

2. Install Helm dependency and Umbrella chart into Kind cluster. It may take some time due to MySQL preparation on fresh install. You can also update values and get fresh chart dependencies by this command:
```
make install
```

3. Expose ports from Kind cluster to localhost to finish and verificate the installation:
```
make expose
```

### Additional commands

* After work you should delete cluster. **All persistent data will be deleted as well**:
```
make cleanup
```
