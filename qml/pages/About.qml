import QtQuick 2.6
import Sailfish.Silica 1.0
import Process 1.0

Page {

    id: page
    allowedOrientations: Orientation.PortraitMask

    Component.onCompleted: {

        versionCheck.start("op", ["--version"]);

    }

    SilicaFlickable {

        anchors.fill: parent
        contentHeight: column.height

        Column {

            id: column
            width: parent.width
            spacing: Theme.paddingMedium

            PageHeader {

                title: qsTr("About")

            }

            Row {

                width: parent.width

                Column {

                    width: parent.width

                    Row {

                        width: aboutIcon.width + aboutTitle.width
                        x: (parent.width - this.width) / 2

                        Image {

                            id: aboutIcon
                            source: "harbour-quaycentral.svg";
                            height: Theme.itemSizeSmall
                            width: height

                        }

                        Label {

                            id: aboutTitle
                            text: "QuayCentral"
                            width: text.width
                            height: Theme.itemSizeSmall
                            verticalAlignment: Qt.AlignVCenter
                            font.pixelSize: Theme.fontSizeLarge
                            anchors.verticalCenter: parent.verticalCenter
                            leftPadding: Theme.paddingMedium

                        }

                    }

                    Row {

                        width: parent.width
                        height: Theme.paddingLarge

                    }

                    Row {

                        width: parent.width - (Theme.horizontalPageMargin * 2)
                        x: Theme.horizontalPageMargin

                        Label {

                            id: aboutTextLabel
                            width: parent.width
                            font.pixelSize: Theme.fontSizeExtraSmall
                            wrapMode: Text.Wrap
                            text: qsTr("A GUI app for the 1Password command-line tool on Sailfish OS.\n\nby Michael J. Barrett\n\nVersion 0.12.1\nLicensed under GNU GPLv3\n\nThank you to JSEHV on GitHub for contributing the app's icon.\n\nQuayCentral is an unofficial application and is in no way associated with 1Password or AgileBits, Inc.\n\nVersion %1 of the 1Password command-line tool is installed on your device.").arg(cliVersion);
                            topPadding: Theme.paddingLarge
                            bottomPadding: Theme.paddingLarge

                        }

                    }

                    Row {

                        width: parent.width
                        height: Theme.paddingLarge

                    }

                    Row {

                        width: parent.width - (Theme.horizontalPageMargin * 2)
                        x: Theme.horizontalPageMargin

                        Column {

                            width: parent.width * 0.5
                            height: Theme.itemSizeLarge

                            Image {

                                source: Theme.colorScheme == Theme.DarkOnLight ? "GitHub_Lockup_Black.svg" : "GitHub_Lockup_White.svg"
                                fillMode: Image.PreserveAspectFit
                                width: parent.width * 0.74
                                anchors.verticalCenter: parent.verticalCenter
                                x: parent.width * 0.13

                                MouseArea {

                                    anchors.fill: parent
                                    onClicked: Qt.openUrlExternally("https://github.com/mjebdev/harbour-quaycentral");

                                }

                            }

                        }

                        Column {

                            width: parent.width * 0.5
                            height: Theme.itemSizeLarge

                            Image {

                                source: Theme.colorScheme == Theme.DarkOnLight ? "support_me_on_kofi_badge_beige.png" : "support_me_on_kofi_badge_dark.png" // text in badge to match as opposed to badge overall
                                fillMode: Image.PreserveAspectFit
                                width: parent.width * 0.74
                                anchors.verticalCenter: parent.verticalCenter
                                x: parent.width * 0.13

                                MouseArea {

                                    anchors.fill: parent
                                    onClicked: Qt.openUrlExternally("https://www.ko-fi.com/mjebdev");

                                }

                            }

                        }

                    }

                    Row {

                        height: Theme.paddingLarge
                        width: parent.width

                    }

                }

            }

        }

    }

    Process {

        id: versionCheck

        onReadyReadStandardOutput: {

            cliVersion = readAllStandardOutput();
            cliVersion = cliVersion.trim();

        }

    }

}
