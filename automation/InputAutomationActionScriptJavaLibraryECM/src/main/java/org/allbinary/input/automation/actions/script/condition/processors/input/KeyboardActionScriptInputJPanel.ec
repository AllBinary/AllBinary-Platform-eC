/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "LogUtil"
import "CommonStrings"
import "KeyboardActionScriptInputInterface"
import "DefaultComboBoxModel"
import "TempInputRobotNames"
import "InputRobot"
import "KeyNameDefaultComboBoxModelFactory"
import "KeyCharDefaultComboBoxModelFactory"
import "ComboBoxModel"
import "StringValidationUtil"
import "InputRobotFactory"
import "KeySingletonFactory"
import "JDialog"
import "JLabel"
import "JComboBox"
import "JTextField"
import "JRadioButton"
import "JButton"
import "Dimension"
import "SwingConstants"
import "ActionListener"
import "ActionEvent"
import "CommonPhoneStrings"
import "BorderFactory"
import "Insets"
import "GroupLayout"
import "LayoutStyle"

public class KeyboardActionScriptInputJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject keyActionScriptInputInterface;
   JLabel addKeyJLabel;
   JLabel delayBetweenJLabel;
   JTextField delayJTextField;
   JLabel holdTimeJLabel;
   JComboBox inputAutomationTypeJComboBox;
   JLabel inputTypeJLabel;
   JLabel jLabel1;
   JPanel jPanel1;
   JButton keyActionJButton;
   JDialog keyActionJDialog;
   JComboBox keyIntegerJComboBox;
   JComboBox keyNameJComboBox;
   JRadioButton normalJRadioButton;
   JButton okJButton;
   JRadioButton pressJRadioButton;
   JRadioButton releaseJRadioButton;
   JRadioButton sequenceJRadioButton;
   JRadioButton simultaneousJRadioButton;
   JLabel testJLabel;
   JTextField textJTextField;
   JTextField timeJTextField;
   JLabel titleJLabel;

   void jfields_KeyboardActionScriptInputJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   KeyboardActionScriptInputJPanel jinit_KeyboardActionScriptInputJPanel_1(JObject keyActionScriptInputInterface)
   {
      jinit_JPanel_0();
      jfields_KeyboardActionScriptInputJPanel();
      {
        DefaultComboBoxModel defaultComboBoxModel;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.keyActionScriptInputInterface = keyActionScriptInputInterface;
        defaultComboBoxModel = (DefaultComboBoxModel { }).jinit_DefaultComboBoxModel_0();
        defaultComboBoxModel.addElement((TempInputRobotNames_jclinit(), TempInputRobotNames_DX_NAME));
        defaultComboBoxModel.addElement((InputRobot_jclinit(), InputRobot_NAME));
        this.inputAutomationTypeJComboBox.setModel(defaultComboBoxModel);
        this.keyNameJComboBox.setModel(KeyNameDefaultComboBoxModelFactory_getInstance());
        this.keyIntegerJComboBox.setModel(KeyCharDefaultComboBoxModelFactory_getInstance());
        if (((bool (*)(void *))JR_method(this.keyActionScriptInputInterface, "isNormal"))(this.keyActionScriptInputInterface)) {
            this.normalJRadioButton.setSelected(true);
            this.pressJRadioButton.setSelected(false);
            this.releaseJRadioButton.setSelected(false);
        } else if (((bool (*)(void *))JR_method(this.keyActionScriptInputInterface, "isPress"))(this.keyActionScriptInputInterface)) {
            this.normalJRadioButton.setSelected(false);
            this.pressJRadioButton.setSelected(true);
            this.releaseJRadioButton.setSelected(false);
        } else if (((bool (*)(void *))JR_method(this.keyActionScriptInputInterface, "isRelease"))(this.keyActionScriptInputInterface)) {
            this.normalJRadioButton.setSelected(false);
            this.pressJRadioButton.setSelected(false);
            this.releaseJRadioButton.setSelected(true);
        }
        this.set_();
      }
      return this;
   }
   void set_()
   {
        ComboBoxModel inputTypeComboBoxModel;
        inputTypeComboBoxModel = this.inputAutomationTypeJComboBox.getModel();
        
        inputTypeComboBoxModel.setSelectedItem(((JString)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(this.keyActionScriptInputInterface, "getInputRobotInterface"))(this.keyActionScriptInputInterface)), "getName"))(((JObject)((void * (*)(void *))JR_method(this.keyActionScriptInputInterface, "getInputRobotInterface"))(this.keyActionScriptInputInterface)))));
        this.textJTextField.setText(((JString)((void * (*)(void *))JR_method(this.keyActionScriptInputInterface, "getText"))(this.keyActionScriptInputInterface)));
        this.delayJTextField.setText(JR_ofInt(((int (*)(void *))JR_method(this.keyActionScriptInputInterface, "getDelayBetweenKeys"))(this.keyActionScriptInputInterface)));
        this.timeJTextField.setText(JR_ofInt(((int (*)(void *))JR_method(this.keyActionScriptInputInterface, "getTime"))(this.keyActionScriptInputInterface)));
        ((void (*)(void *))JR_method(this.keyActionScriptInputInterface, "log"))(this.keyActionScriptInputInterface);
   }
   void updateInputType()
   {
      StringValidationUtil jtemp2;
      InputRobotFactory jtemp3;
        ComboBoxModel comboBoxModel;
        JString selectedItem;
        comboBoxModel = this.inputAutomationTypeJComboBox.getModel();
        selectedItem = ((JString)(comboBoxModel.getSelectedItem()));
        jtemp2 = StringValidationUtil_getInstance();
        if (!jtemp2.isEmpty(selectedItem)) {
            jtemp3 = InputRobotFactory_getInstance();
            ((void (*)(void *, void *))JR_method(this.keyActionScriptInputInterface, "setInputRobotInterface"))(this.keyActionScriptInputInterface, jtemp3.get__1(selectedItem));
        }
   }
   Integer getSelectedKey()
   {
      StringValidationUtil jtemp4;
        ComboBoxModel comboBoxModel;
        JString selectedItem;
        comboBoxModel = this.keyNameJComboBox.getModel();
        selectedItem = ((JString)(comboBoxModel.getSelectedItem()));
        jtemp4 = StringValidationUtil_getInstance();
        if (!jtemp4.isEmpty(selectedItem)) {
            
            return ((Integer)(KeySingletonFactory_getHashtable().get_(selectedItem)));
        }
        return null;
   }
   void updateKeys()
   {
        JString text;
        text = this.textJTextField.getText();
        ((void (*)(void *, void *))JR_method(this.keyActionScriptInputInterface, "setText"))(this.keyActionScriptInputInterface, text);
   }
   void update()
   {
        this.updateInputType();
        this.updateKeys();
        
        ((void (*)(void *, int))JR_method(this.keyActionScriptInputInterface, "setTime"))(this.keyActionScriptInputInterface, Integer_valueOfString(this.timeJTextField.getText()).intValue());
        ((void (*)(void *))JR_method(this.keyActionScriptInputInterface, "log"))(this.keyActionScriptInputInterface);
   }
   virtual JDialog getKeyActionJDialog()
   {
        return this.keyActionJDialog;
   }
   virtual void setKeyActionJDialog(JDialog keyActionJDialog)
   {
        this.keyActionJDialog = keyActionJDialog;
   }
   void initComponents()
   {
      CommonPhoneStrings jtemp7;
      CommonPhoneStrings jtemp8;
      CommonPhoneStrings jtemp9;
        GroupLayout keyActionJDialogLayout;
        GroupLayout layout;
        this.keyActionJDialog = (JDialog { }).jinit_JDialog_0();
        this.titleJLabel = (JLabel { }).jinit_JLabel_0();
        this.addKeyJLabel = (JLabel { }).jinit_JLabel_0();
        this.keyNameJComboBox = (JComboBox { }).jinit_JComboBox_0();
        this.timeJTextField = (JTextField { }).jinit_JTextField_0();
        this.holdTimeJLabel = (JLabel { }).jinit_JLabel_0();
        this.inputAutomationTypeJComboBox = (JComboBox { }).jinit_JComboBox_0();
        this.inputTypeJLabel = (JLabel { }).jinit_JLabel_0();
        this.delayJTextField = (JTextField { }).jinit_JTextField_0();
        this.delayBetweenJLabel = (JLabel { }).jinit_JLabel_0();
        this.testJLabel = (JLabel { }).jinit_JLabel_0();
        this.textJTextField = (JTextField { }).jinit_JTextField_0();
        this.pressJRadioButton = (JRadioButton { }).jinit_JRadioButton_0();
        this.releaseJRadioButton = (JRadioButton { }).jinit_JRadioButton_0();
        this.normalJRadioButton = (JRadioButton { }).jinit_JRadioButton_0();
        this.simultaneousJRadioButton = (JRadioButton { }).jinit_JRadioButton_0();
        this.sequenceJRadioButton = (JRadioButton { }).jinit_JRadioButton_0();
        this.jPanel1 = (JPanel { }).jinit_JPanel_0();
        this.okJButton = (JButton { }).jinit_JButton_0();
        this.keyIntegerJComboBox = (JComboBox { }).jinit_JComboBox_0();
        this.keyActionJButton = (JButton { }).jinit_JButton_0();
        this.jLabel1 = (JLabel { }).jinit_JLabel_0();
        this.keyActionJDialog.setMinimumSize((Dimension { }).jinit_Dimension_2(255, 280));
        this.titleJLabel.setHorizontalAlignment(SwingConstants_CENTER);
        this.titleJLabel.setText(JR_lit("Keyboard Input Options"));
        this.addKeyJLabel.setText(JR_lit("Add Key:"));
        this.keyNameJComboBox.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        jtemp7 = CommonPhoneStrings_getInstance();
        this.timeJTextField.setText(jtemp7.ZERO);
        this.holdTimeJLabel.setText(JR_lit("Hold Time (ms):"));
        this.inputTypeJLabel.setText(JR_lit("Input Type:"));
        jtemp8 = CommonPhoneStrings_getInstance();
        this.delayJTextField.setText(jtemp8.ZERO);
        this.delayBetweenJLabel.setText(JR_lit("Delay Between Keys (ms):"));
        this.testJLabel.setText(JR_lit("Text:"));
        jtemp9 = CommonPhoneStrings_getInstance();
        this.textJTextField.setText(jtemp9.ZERO);
        this.pressJRadioButton.setText(JR_lit("Press"));
        this.pressJRadioButton.setBorder(BorderFactory_createEmptyBorder(0, 0, 0, 0));
        this.pressJRadioButton.setMargin((Insets { }).jinit_Insets_4(0, 0, 0, 0));
        this.pressJRadioButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.releaseJRadioButton.setText(JR_lit("Release"));
        this.releaseJRadioButton.setBorder(BorderFactory_createEmptyBorder(0, 0, 0, 0));
        this.releaseJRadioButton.setMargin((Insets { }).jinit_Insets_4(0, 0, 0, 0));
        this.releaseJRadioButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.normalJRadioButton.setSelected(true);
        this.normalJRadioButton.setText(JR_lit("Normal"));
        this.normalJRadioButton.setBorder(BorderFactory_createEmptyBorder(0, 0, 0, 0));
        this.normalJRadioButton.setMargin((Insets { }).jinit_Insets_4(0, 0, 0, 0));
        this.normalJRadioButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.simultaneousJRadioButton.setSelected(true);
        this.simultaneousJRadioButton.setText(JR_lit("Simultaneous"));
        this.simultaneousJRadioButton.setBorder(BorderFactory_createEmptyBorder(0, 0, 0, 0));
        this.simultaneousJRadioButton.setMargin((Insets { }).jinit_Insets_4(0, 0, 0, 0));
        this.simultaneousJRadioButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.sequenceJRadioButton.setText(JR_lit("Sequence"));
        this.sequenceJRadioButton.setBorder(BorderFactory_createEmptyBorder(0, 0, 0, 0));
        this.sequenceJRadioButton.setMargin((Insets { }).jinit_Insets_4(0, 0, 0, 0));
        this.sequenceJRadioButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.okJButton.setText(JR_lit("OK"));
        this.okJButton.setHorizontalTextPosition(SwingConstants_CENTER);
        this.okJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jPanel1.add(this.okJButton);
        this.keyIntegerJComboBox.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        keyActionJDialogLayout = (GroupLayout { }).jinit_GroupLayout_1(this.keyActionJDialog.getContentPane());
        
        this.keyActionJDialog.getContentPane().setLayout(keyActionJDialogLayout);
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        keyActionJDialogLayout.setHorizontalGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(keyActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(keyActionJDialogLayout.createSequentialGroup().addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING, false).addComponent(this.addKeyJLabel, GroupLayout_DEFAULT_SIZE, GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.inputTypeJLabel, GroupLayout_DEFAULT_SIZE, GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE))).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.TRAILING).addComponent(this.inputAutomationTypeJComboBox, 0, 148, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.textJTextField, GroupLayout_Alignment.LEADING, GroupLayout_DEFAULT_SIZE, 148, (Short_jclinit(), Short_MAX_VALUE)).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(this.keyNameJComboBox, 0, 101, (Short_jclinit(), Short_MAX_VALUE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.keyIntegerJComboBox, GroupLayout_PREFERRED_SIZE, 41, GroupLayout_PREFERRED_SIZE)))).addComponent(this.testJLabel, GroupLayout_PREFERRED_SIZE, 60, GroupLayout_PREFERRED_SIZE).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(this.normalJRadioButton).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.pressJRadioButton).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.releaseJRadioButton).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, 48, GroupLayout_PREFERRED_SIZE)).addGroup(GroupLayout_Alignment.TRAILING, keyActionJDialogLayout.createSequentialGroup().addComponent(this.holdTimeJLabel).addGap(22, 22, 22).addComponent(this.timeJTextField, GroupLayout_DEFAULT_SIZE, 113, (Short_jclinit(), Short_MAX_VALUE))).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(this.delayBetweenJLabel).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, 15, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.delayJTextField, GroupLayout_PREFERRED_SIZE, 68, GroupLayout_PREFERRED_SIZE)).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(this.simultaneousJRadioButton).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.sequenceJRadioButton))).addContainerGap()).addComponent(this.titleJLabel, GroupLayout_Alignment.TRAILING, GroupLayout_DEFAULT_SIZE, 229, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.jPanel1, GroupLayout_DEFAULT_SIZE, 229, (Short_jclinit(), Short_MAX_VALUE)));
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        keyActionJDialogLayout.setVerticalGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(this.titleJLabel).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.inputTypeJLabel).addComponent(this.inputAutomationTypeJComboBox, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.addKeyJLabel).addComponent(this.keyIntegerJComboBox, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.keyNameJComboBox, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.testJLabel).addComponent(this.textJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.pressJRadioButton).addComponent(this.normalJRadioButton).addComponent(this.releaseJRadioButton)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.holdTimeJLabel).addComponent(this.timeJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.delayBetweenJLabel).addComponent(this.delayJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.simultaneousJRadioButton).addComponent(this.sequenceJRadioButton)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jPanel1, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addContainerGap()));
        this.setMinimumSize((Dimension { }).jinit_Dimension_2(100, 0));
        this.keyActionJButton.setText(JR_lit("Edit"));
        this.keyActionJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel1.setText(JR_lit("Key:"));
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, 49, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.keyActionJButton)));
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.keyActionJButton)));
   }
   void prependText(Integer integer)
   {
        if (integer != null) {
            JString newKey;
            newKey = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("&#")), JR_ofString(integer.toString()))), JR_ofString(JR_lit(";")));
            this.textJTextField.setText(JR_concat(JR_ofString(newKey), JR_ofString(this.textJTextField.getText())));
        }
   }
   void keyIntegerJComboBoxActionPerformed(ActionEvent evt)
   {
        this.keyIntegerJComboBox.getSelectedIndex();
        this.keyNameJComboBox.setSelectedIndex(this.keyIntegerJComboBox.getSelectedIndex());
   }
   void sequenceJRadioButtonActionPerformed(ActionEvent evt)
   {
      CommonPhoneStrings jtemp91;
        if (this.sequenceJRadioButton.isSelected()) {
            jtemp91 = CommonPhoneStrings_getInstance();
            this.delayJTextField.setText(jtemp91.ONE);
            this.simultaneousJRadioButton.setSelected(false);
        }
   }
   void simultaneousJRadioButtonActionPerformed(ActionEvent evt)
   {
      CommonPhoneStrings jtemp92;
        if (this.simultaneousJRadioButton.isSelected()) {
            jtemp92 = CommonPhoneStrings_getInstance();
            this.delayJTextField.setText(jtemp92.ZERO);
            this.sequenceJRadioButton.setSelected(false);
        }
   }
   void keyNameJComboBoxActionPerformed(ActionEvent evt)
   {
        Integer integer;
        integer = this.getSelectedKey();
        this.prependText(integer);
        this.keyIntegerJComboBox.setSelectedIndex(this.keyNameJComboBox.getSelectedIndex());
   }
   void okJButtonActionPerformed(ActionEvent evt)
   {
      JDialog jtemp93;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.update();
            jtemp93 = this.getKeyActionJDialog();
            jtemp93.setVisible(false);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("okButtonActionPerformed"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void keyActionJButtonActionPerformed(ActionEvent evt)
   {
      JDialog jtemp94;
        jtemp94 = this.getKeyActionJDialog();
        jtemp94.setVisible(true);
   }
   void normalJRadioButtonActionPerformed(ActionEvent evt)
   {
        if (this.normalJRadioButton.isSelected()) {
            ((void (*)(void *))JR_method(this.keyActionScriptInputInterface, "setNormal"))(this.keyActionScriptInputInterface);
            this.pressJRadioButton.setSelected(false);
            this.releaseJRadioButton.setSelected(false);
        }
   }
   void releaseJRadioButtonActionPerformed(ActionEvent evt)
   {
        if (this.releaseJRadioButton.isSelected()) {
            ((void (*)(void *, bool))JR_method(this.keyActionScriptInputInterface, "setRelease"))(this.keyActionScriptInputInterface, true);
            ((void (*)(void *, bool))JR_method(this.keyActionScriptInputInterface, "setPress"))(this.keyActionScriptInputInterface, false);
            this.pressJRadioButton.setSelected(false);
            this.normalJRadioButton.setSelected(false);
        }
   }
   void pressJRadioButtonActionPerformed(ActionEvent evt)
   {
        if (this.pressJRadioButton.isSelected()) {
            ((void (*)(void *, bool))JR_method(this.keyActionScriptInputInterface, "setPress"))(this.keyActionScriptInputInterface, true);
            ((void (*)(void *, bool))JR_method(this.keyActionScriptInputInterface, "setRelease"))(this.keyActionScriptInputInterface, false);
            this.releaseJRadioButton.setSelected(false);
            this.normalJRadioButton.setSelected(false);
        }
   }
};


void KeyboardActionScriptInputJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


