#!/bin/bash

source ./_release_common.sh
source ./_test_common.sh
source ./build_bundle_image.sh

function main {
	set_up

	if [[ "${#}" -eq 1 ]]
	then
		"${1}"
	else
		test_build_bundle_image_get_docker_image_name
		test_build_bundle_image_get_docker_label_name
		test_build_bundle_image_get_latest_tomcat_version
		test_build_bundle_image_get_service_pack_name
		test_build_bundle_image_get_trial_license_product_version
		test_build_bundle_image_has_optional_packages
		test_build_bundle_image_set_parent_image
	fi

	tear_down
}

function set_up {
	common_set_up

	export TEMP_DIR=${PWD}
	export _LATEST_TOMCAT_VERSION_TEST=$( \
		get_latest_version_from_url \
			"http://dlcdn.apache.org/tomcat/tomcat-9/" \
			"9\.\d+\.\d+")
}

function tear_down {
	common_tear_down

	unset TEMP_DIR
	unset _LATEST_TOMCAT_VERSION_TEST
}

function test_build_bundle_image_get_docker_image_name {
	_test_build_bundle_image_get_docker_image_name "2025.q1.0-lts" "dxp"
	_test_build_bundle_image_get_docker_image_name "2026.q4.0-cms" "cms"
	_test_build_bundle_image_get_docker_image_name "7.4.13-u124" "dxp"
	_test_build_bundle_image_get_docker_image_name "7.4.13-u155-cms" "cms"
	_test_build_bundle_image_get_docker_image_name "7.4.13.nightly" "dxp"

	LIFERAY_DOCKER_RELEASE_CANDIDATE="true"

	_test_build_bundle_image_get_docker_image_name "2025.q1.0-lts-1739837301" "release-candidates"
	_test_build_bundle_image_get_docker_image_name "2026.q4.0-cms-1792705742" "release-candidates"

	unset LIFERAY_DOCKER_RELEASE_CANDIDATE

	LIFERAY_RELEASE_CMS_WEEKLY="true"

	_test_build_bundle_image_get_docker_image_name "cms-weekly" "release-candidates"

	unset LIFERAY_RELEASE_CMS_WEEKLY
}

function test_build_bundle_image_get_docker_label_name {
	_test_build_bundle_image_get_docker_label_name "2025.q1.0-lts" "Liferay DXP"
	_test_build_bundle_image_get_docker_label_name "2026.q4.0-cms" "Liferay CMS"
	_test_build_bundle_image_get_docker_label_name "7.4.13-u124" "Liferay DXP"
	_test_build_bundle_image_get_docker_label_name "7.4.13-u155-cms" "Liferay CMS"

	LIFERAY_RELEASE_CMS_WEEKLY="true"

	_test_build_bundle_image_get_docker_label_name "cms-weekly" "Liferay CMS"

	unset LIFERAY_RELEASE_CMS_WEEKLY
}

function test_build_bundle_image_get_latest_tomcat_version {
	_test_build_bundle_image_get_latest_tomcat_version "9.0.107" "10.1.40" "${_LATEST_TOMCAT_VERSION_TEST}"
	_test_build_bundle_image_get_latest_tomcat_version "9.0.83" "" "${_LATEST_TOMCAT_VERSION_TEST}"
	_test_build_bundle_image_get_latest_tomcat_version "9.0.84" "9.0.9999" "9.0.9999"
	_test_build_bundle_image_get_latest_tomcat_version "9.0.9999" "" "9.0.9999"

	_LATEST_TOMCAT_VERSION_TEST=$( \
		get_latest_version_from_url \
			"http://dlcdn.apache.org/tomcat/tomcat-10/" \
			"10\.\d+\.\d+")

	_test_build_bundle_image_get_latest_tomcat_version "10.1.40" "" "${_LATEST_TOMCAT_VERSION_TEST}"
	_test_build_bundle_image_get_latest_tomcat_version "10.1.40" "11.1.40" "${_LATEST_TOMCAT_VERSION_TEST}"
	_test_build_bundle_image_get_latest_tomcat_version "10.1.41" "10.1.9999" "10.1.9999"
	_test_build_bundle_image_get_latest_tomcat_version "10.1.9999" "" "10.1.9999"
}

function test_build_bundle_image_get_service_pack_name {
	_test_build_bundle_image_get_service_pack_name "files.liferay.com/private/ee/portal/7.1.10.3/liferay-dxp-tomcat-7.1.10.3-sp3-slim-20191118185746787.7z" "sp3"
	_test_build_bundle_image_get_service_pack_name "releases-cdn.liferay.com/dxp/2025.q1.16-lts/liferay-dxp-tomcat-2025.q1.16-lts-1754291360.7z" ""
	_test_build_bundle_image_get_service_pack_name "releases-cdn.liferay.com/dxp/2025.q4.0/liferay-dxp-tomcat-2025.q4.0-1763738566.7z" ""
	_test_build_bundle_image_get_service_pack_name "releases-cdn.liferay.com/dxp/7.0.10-de-91/liferay-dxp-digital-enterprise-tomcat-7.0.10-de-91-slim-20200420163527702.7z" ""
	_test_build_bundle_image_get_service_pack_name "releases-cdn.liferay.com/dxp/7.0.10.17/liferay-dxp-digital-enterprise-tomcat-7.0.10.17-sp17-slim-20211014075354439.7z" "sp17"
	_test_build_bundle_image_get_service_pack_name "releases-cdn.liferay.com/dxp/7.1.10-dxp-18/liferay-dxp-tomcat-7.1.10-dxp-18-slim-20200708071442461.7z" ""
	_test_build_bundle_image_get_service_pack_name "releases-cdn.liferay.com/dxp/7.2.10.7/liferay-dxp-tomcat-7.2.10.7-sp7-slim-20220627032045494.7z" "sp7"
	_test_build_bundle_image_get_service_pack_name "releases-cdn.liferay.com/dxp/7.3.10-u36/liferay-dxp-tomcat-7.3.10-u36-1706652128.7z" ""
	_test_build_bundle_image_get_service_pack_name "releases-cdn.liferay.com/dxp/7.3.10-u4/liferay-dxp-tomcat-7.3.10.u4-20220510200601795.7z" ""
	_test_build_bundle_image_get_service_pack_name "releases-cdn.liferay.com/dxp/7.3.10.3/liferay-dxp-tomcat-7.3.10.3-sp3-20211220153201800.7z" "sp3"
	_test_build_bundle_image_get_service_pack_name "releases-cdn.liferay.com/dxp/7.4.13-u130/liferay-dxp-tomcat-7.4.13-u130-1733144371.7z" ""
}

function test_build_bundle_image_get_trial_license_product_version {
	_test_build_bundle_image_get_trial_license_product_version "2025.q1.30-lts" "7.4"
	_test_build_bundle_image_get_trial_license_product_version "2025.q4.12" "7.4"
	_test_build_bundle_image_get_trial_license_product_version "2026.q1.0-lts" "2026.q1"
	_test_build_bundle_image_get_trial_license_product_version "2026.q4.3-cms" "2026.q4"
	_test_build_bundle_image_get_trial_license_product_version "7.0.10-de-102" "7.0"
	_test_build_bundle_image_get_trial_license_product_version "7.3.10-u36" "7.3"
	_test_build_bundle_image_get_trial_license_product_version "7.4.13-u156-cms" "7.4"
	_test_build_bundle_image_get_trial_license_product_version "7.4.13.nightly" "7.4"
}

function test_build_bundle_image_has_optional_packages {
	_test_build_bundle_image_has_optional_packages "2025.q1.11-lts" "0"
	_test_build_bundle_image_has_optional_packages "2025.q2.8" "0"
	_test_build_bundle_image_has_optional_packages "2025.q2.9" "1"
	_test_build_bundle_image_has_optional_packages "7.0.10-sp17" "0"
	_test_build_bundle_image_has_optional_packages "7.3.10-sp3,7.3.10-dxp-3" "0"
	_test_build_bundle_image_has_optional_packages "7.4.13-u137" "0"
	_test_build_bundle_image_has_optional_packages "7.4.13-u138" "1"
	_test_build_bundle_image_has_optional_packages "7.4.13.nightly" "1"
}

function test_build_bundle_image_set_parent_image {
	_test_build_bundle_image_set_parent_image "2024.q2.0" "jdk11" "jdk11"
	_test_build_bundle_image_set_parent_image "2024.q3.0" "jdk21" "jdk21"
	_test_build_bundle_image_set_parent_image "2025.q1.0" "jdk21" "jdk21"
	_test_build_bundle_image_set_parent_image "2026.q4.0-cms" "jdk21" "jdk21"
	_test_build_bundle_image_set_parent_image "7.2.10.8" "jdk11-jdk8" "jdk11-jdk8"
	_test_build_bundle_image_set_parent_image "7.3.10-u36" "jdk11-jdk8" "jdk11-jdk8"
	_test_build_bundle_image_set_parent_image "7.4.13.nightly" "jdk21" "jdk21"
	_test_build_bundle_image_set_parent_image "7.4.13-u124" "jdk11" "jdk11"
	_test_build_bundle_image_set_parent_image "7.4.13-u125" "jdk21" "jdk21"

	unset LIFERAY_DOCKER_RELEASE_VERSION
}

function _set_dockerfile {
	echo -e "FROM --platform=amd64 liferay/${1}:latest AS liferay-${1}\n" > "${3}"
	echo -e "FROM liferay-${2}\n" >> "${3}"
}

function _test_build_bundle_image_get_docker_image_name {
	assert_equals "$(get_docker_image_name "${1}")" "${2}"
}

function _test_build_bundle_image_get_docker_label_name {
	assert_equals "$(get_docker_label_name "${1}")" "${2}"
}

function _test_build_bundle_image_get_latest_tomcat_version {
	echo "app.server.tomcat.version=${2}" > app.server.properties

	assert_equals "$(get_latest_tomcat_version "${1}")" "${3}"
}

function _test_build_bundle_image_get_service_pack_name {
	assert_equals "$(get_service_pack_name "${1}")" "${2}"
}

function _test_build_bundle_image_get_trial_license_product_version {
	assert_equals "$(get_trial_license_product_version "${1}")" "${2}"
}

function _test_build_bundle_image_has_optional_packages {
	has_optional_packages "${1}"

	assert_equals "${?}" "${2}"
}

function _test_build_bundle_image_set_parent_image {
	LIFERAY_DOCKER_RELEASE_VERSION=${1}

	_set_dockerfile "jdk21" "jdk21" "Dockerfile"

	set_parent_image

	_set_dockerfile "${2}" "${3}" "expected.Dockerfile"

	assert_equals Dockerfile expected.Dockerfile

	rm --force Dockerfile
	rm --force expected.Dockerfile
}

main "${@}"