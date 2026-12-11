//////////////////////////////////////////////////////////////////////
//
// BeeBEEP
//
// Peer-to-peer (P2P) secure messenger for mobile and desktop platforms.
//
// Copyright (C) 2010-2026 Marco Mastroddi
// SPDX-License-Identifier: GPL-3.0-only
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License version 3 as
// published by the Free Software Foundation.
//
// This program is distributed in the hope that it will be useful, but
// WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU
// General Public License for more details. You should have received a
// copy of it along with this program (LICENSE); if not, see
// <https://www.gnu.org/licenses/>.
//
// Author: Marco Mastroddi <https://www.marcomastroddi.com>
//
//////////////////////////////////////////////////////////////////////

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

// A read-only "label over value" row inside a SettingsSection card --
// the profile fields on MyProfileScreen.qml/ContactDetailScreen.qml. Hides
// itself when the value is empty (the section's divider logic follows
// visibility, so an absent field leaves no gap). The bottom divider is
// managed by the enclosing SettingsSection.
Item
{
  id: info_row

  property string label
  property string value
  /** Managed by SettingsSection -- off on the card's last visible row. */
  property bool showDivider: true
  property bool dividerHooked: false

  Layout.fillWidth: true
  visible: value.length > 0
  implicitHeight: content_column.implicitHeight + 20

  ColumnLayout
  {
    id: content_column
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.verticalCenter: parent.verticalCenter
    anchors.leftMargin: 14
    anchors.rightMargin: 14
    spacing: 2

    PlainLabel
    {
      horizontalAlignment: Text.AlignLeft
      Layout.fillWidth: true
      text: info_row.label
      wrapMode: Text.Wrap // never clipped at the card's edge, at any text size
      font.pointSize: theme.fontSizeCaption
      color: theme.textSecondaryColor
    }

    // The value is text to keep: a person's details -- a name, an e-mail, a
    // phone number -- and where they are, a hostname or an address, are what
    // one writes down somewhere else. So it selects with the mouse (drag
    // over it) and with the keyboard once it has focus, and copies with the
    // standard shortcut. A read-only TextEdit, not a Label: Text has no
    // selection of its own in Qt 6, and this is the same shape
    // LicenseScreen.qml gives the license text. Plain text, as every Label:
    // never a markup a peer wrote, rendered as one.
    //
    // Out of the tab order on purpose (activeFocusOnTab): a click gives it
    // the focus the copy shortcut needs, and Tab keeps walking the screen's
    // own controls instead of stopping at every value.
    TextEdit
    {
      horizontalAlignment: Text.AlignLeft
      Layout.fillWidth: true
      readOnly: true
      selectByMouse: true
      selectByKeyboard: true
      activeFocusOnTab: false
      textFormat: TextEdit.PlainText
      wrapMode: TextEdit.Wrap // never clipped at the card's edge, at any text size
      text: info_row.value
      font.pointSize: theme.fontSizeBody // the body size a plain Label takes here
      color: theme.textPrimaryColor
      selectionColor: theme.accentColor
      selectedTextColor: theme.textOnAccentColor
      Accessible.role: Accessible.StaticText
      Accessible.name: info_row.label + ", " + text
    }
  }

  Rectangle
  {
    visible: info_row.showDivider
    height: 1
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    anchors.leftMargin: 14
    color: theme.dividerColor
  }
}
