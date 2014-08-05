#
# Copyright (C) 2014 Cyanogen, Inc.
#

ifeq ($(strip $(LOCAL_MAVEN_GROUP)),)
  $(error LOCAL_MAVEN_GROUP not defined.)
endif
ifeq ($(strip $(LOCAL_MAVEN_ARTIFACT)),)
  $(error LOCAL_MAVEN_ARTIFACT not defined.)
endif
ifeq ($(strip $(LOCAL_MAVEN_VERSION)),)
  $(error LOCAL_MAVEN_VERSION not defined.)
endif

artifact_filename := $(LOCAL_MAVEN_GROUP).$(LOCAL_MAVEN_ARTIFACT)-$(LOCAL_MAVEN_VERSION)
specifier := $(LOCAL_MAVEN_GROUP):$(LOCAL_MAVEN_ARTIFACT):$(LOCAL_MAVEN_VERSION)
ifneq ($(LOCAL_MAVEN_PACKAGING),)
  artifact_filename := $(artifact_filename).$(LOCAL_MAVEN_PACKAGING)
  specifier := $(specifier):$(LOCAL_MAVEN_PACKAGING)
else
  artifact_filename := $(artifact_filename).jar
endif

LOCAL_PREBUILT_MODULE_FILE=$(call intermediates-dir-for,JAVA_LIBRARIES,$(LOCAL_MODULE),,COMMON)/$(artifact_filename)

$(LOCAL_PREBUILT_MODULE_FILE):
	@mvn dependency:copy -q \
		-Dartifact=$(specifier) \
		-DoutputDirectory=$(dir $(LOCAL_PREBUILT_MODULE_FILE)) \
		-Dmdep.prependGroupId=true \
		-Dmdep.overWriteSnapshots=true \
		-Dmdep.overWriteReleases=true

include $(BUILD_PREBUILT)
