PRODUCT_PACKAGES += \
OnePlusCamera \
libsingle_camera_bokeh_native \
privapp-permissions-oneplus-camera \
oplus-camera-permissions \
    OplusPermStub

# OnePlusCameraService is intentionally NOT shipped. Its manifest declares
# android:sharedUserId="android.uid.system" but the APK is signed with the
# OnePlus release key, so PackageManager rejects it at boot (shared-UID
# signature mismatch against the platform). It cannot run unless it is
# re-signed with the platform key, which would give an OEM service full system
# UID. com.oneplus.camera logs "Fail to open camera service" but preview and
# still capture do not depend on it.
