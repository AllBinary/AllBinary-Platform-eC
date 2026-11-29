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
import "MouseActionScriptInputInterface"
import "CommonLabels"
import "DefaultComboBoxModel"
import "TempInputRobotNames"
import "InputRobot"
import "ComboBoxModel"
import "InputEvent"
import "StringValidationUtil"
import "InputRobotFactory"
import "JDialog"
import "JLabel"
import "JButton"
import "JCheckBox"
import "JTextField"
import "JComboBox"
import "Dimension"
import "ActionListener"
import "ActionEvent"
import "CommonPhoneStrings"
import "BorderFactory"
import "Insets"
import "GroupLayout"
import "LayoutStyle"

public class MouseActionScriptInputJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject mouseActionScriptInputInterface;
   JCheckBox button1JCheckBox;
   JCheckBox button2JCheckBox;
   JComboBox inputAutomationTypeJComboBox;
   JLabel inputTypeJLabel;
   JLabel jLabel1;
   JLabel jLabel2;
   JLabel jLabel3;
   JLabel jLabel4;
   JLabel jLabel5;
   JLabel jLabel6;
   JButton mouseActionJButton;
   JDialog mouseActionJDialog;
   JTextField mouseDelayJTextField;
   JTextField mouseXJTextField;
   JTextField mouseYJTextField;
   JButton okJButton;
   JLabel titleJLabel;

   void jfields_MouseActionScriptInputJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   MouseActionScriptInputJPanel jinit_MouseActionScriptInputJPanel_1(JObject mouseActionScriptInputInterface)
   {
      CommonLabels jtemp1;
      jinit_JPanel_0();
      jfields_MouseActionScriptInputJPanel();
      {
        DefaultComboBoxModel defaultComboBoxModel;
        jtemp1 = CommonLabels_getInstance();
        this.logUtil.putF(JR_concat(JR_ofString(jtemp1.START), JR_ofObject(mouseActionScriptInputInterface)), this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.mouseActionScriptInputInterface = mouseActionScriptInputInterface;
        defaultComboBoxModel = (DefaultComboBoxModel { }).jinit_DefaultComboBoxModel_0();
        defaultComboBoxModel.addElement((TempInputRobotNames_jclinit(), TempInputRobotNames_LOW_NAME));
        defaultComboBoxModel.addElement((TempInputRobotNames_jclinit(), TempInputRobotNames_SYS_NAME));
        defaultComboBoxModel.addElement((InputRobot_jclinit(), InputRobot_NAME));
        this.inputAutomationTypeJComboBox.setModel(defaultComboBoxModel);
        this.set_();
      }
      return this;
   }
   void set_()
   {
        ComboBoxModel inputTypeComboBoxModel;
        inputTypeComboBoxModel = this.inputAutomationTypeJComboBox.getModel();
        
        inputTypeComboBoxModel.setSelectedItem(((JString)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getInputRobotInterface"))(this.mouseActionScriptInputInterface)), "getName"))(((JObject)((void * (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getInputRobotInterface"))(this.mouseActionScriptInputInterface)))));
        if ((((int (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getButtonClicks"))(this.mouseActionScriptInputInterface) & InputEvent_BUTTON1_MASK) != 0) {
            this.button1JCheckBox.setSelected(true);
        } else {
            this.button1JCheckBox.setSelected(false);
        }
        if ((((int (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getButtonClicks"))(this.mouseActionScriptInputInterface) & InputEvent_BUTTON2_MASK) != 0) {
            this.button2JCheckBox.setSelected(true);
        } else {
            this.button2JCheckBox.setSelected(false);
        }
        this.mouseDelayJTextField.setText(JR_ofInt(((int (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getTime"))(this.mouseActionScriptInputInterface)));
        
        this.mouseXJTextField.setText(JR_ofInt(((Point)((void * (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getPoint"))(this.mouseActionScriptInputInterface)).x));
        
        this.mouseYJTextField.setText(JR_ofInt(((Point)((void * (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getPoint"))(this.mouseActionScriptInputInterface)).y));
        ((void (*)(void *))JR_method(this.mouseActionScriptInputInterface, "log"))(this.mouseActionScriptInputInterface);
   }
   void updateInputType()
   {
      StringValidationUtil jtemp5;
      InputRobotFactory jtemp6;
        ComboBoxModel comboBoxModel;
        JString selectedItem;
        comboBoxModel = this.inputAutomationTypeJComboBox.getModel();
        selectedItem = ((JString)(comboBoxModel.getSelectedItem()));
        jtemp5 = StringValidationUtil_getInstance();
        if (!jtemp5.isEmpty(selectedItem)) {
            jtemp6 = InputRobotFactory_getInstance();
            ((void (*)(void *, void *))JR_method(this.mouseActionScriptInputInterface, "setInputRobotInterface"))(this.mouseActionScriptInputInterface, jtemp6.get__1(selectedItem));
        }
   }
   void update()
   {
      StringValidationUtil jtemp7;
      StringValidationUtil jtemp8;
      StringValidationUtil jtemp10;
      StringValidationUtil jtemp11;
        JString mouseXString;
        JString mouseYString;
        this.updateInputType();
        ((void (*)(void *, int))JR_method(this.mouseActionScriptInputInterface, "setTime"))(this.mouseActionScriptInputInterface, Integer_valueOfString(this.mouseDelayJTextField.getText()));
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Button State: ")), JR_ofInt(((int (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getButtonClicks"))(this.mouseActionScriptInputInterface))), this, JR_lit("update"));
        if (this.button1JCheckBox.isSelected()) {
            if ((((int (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getButtonClicks"))(this.mouseActionScriptInputInterface) & InputEvent_BUTTON1_MASK) == 0) {
                ((void (*)(void *, int))JR_method(this.mouseActionScriptInputInterface, "setButtonClicks"))(this.mouseActionScriptInputInterface, ((int (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getButtonClicks"))(this.mouseActionScriptInputInterface) | InputEvent_BUTTON1_MASK);
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Button 1 Selected: ")), JR_ofInt(((int (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getButtonClicks"))(this.mouseActionScriptInputInterface))), this, JR_lit("update"));
            }
        } else {
            if ((((int (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getButtonClicks"))(this.mouseActionScriptInputInterface) & InputEvent_BUTTON1_MASK) != 0) {
                ((void (*)(void *, int))JR_method(this.mouseActionScriptInputInterface, "setButtonClicks"))(this.mouseActionScriptInputInterface, ((int (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getButtonClicks"))(this.mouseActionScriptInputInterface) ^ InputEvent_BUTTON1_MASK);
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Button 1 Deselected: ")), JR_ofInt(((int (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getButtonClicks"))(this.mouseActionScriptInputInterface))), this, JR_lit("update"));
            }
        }
        if (this.button2JCheckBox.isSelected()) {
            if ((((int (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getButtonClicks"))(this.mouseActionScriptInputInterface) & InputEvent_BUTTON2_MASK) == 0) {
                ((void (*)(void *, int))JR_method(this.mouseActionScriptInputInterface, "setButtonClicks"))(this.mouseActionScriptInputInterface, ((int (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getButtonClicks"))(this.mouseActionScriptInputInterface) | InputEvent_BUTTON2_MASK);
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Button 2 Selected: ")), JR_ofInt(((int (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getButtonClicks"))(this.mouseActionScriptInputInterface))), this, JR_lit("update"));
            }
        } else {
            if ((((int (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getButtonClicks"))(this.mouseActionScriptInputInterface) & InputEvent_BUTTON2_MASK) != 0) {
                ((void (*)(void *, int))JR_method(this.mouseActionScriptInputInterface, "setButtonClicks"))(this.mouseActionScriptInputInterface, ((int (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getButtonClicks"))(this.mouseActionScriptInputInterface) ^ InputEvent_BUTTON2_MASK);
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Button 2 Deselected: ")), JR_ofInt(((int (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getButtonClicks"))(this.mouseActionScriptInputInterface))), this, JR_lit("update"));
            }
        }
        mouseXString = this.mouseXJTextField.getText();
        jtemp7 = StringValidationUtil_getInstance();
        jtemp8 = StringValidationUtil_getInstance();
        if (!jtemp7.isEmpty(mouseXString) && jtemp8.isNumber(mouseXString)) {
            
            ((Point)((void * (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getPoint"))(this.mouseActionScriptInputInterface)).x = Integer_parseInt_1(mouseXString);
        }
        mouseYString = this.mouseYJTextField.getText();
        jtemp10 = StringValidationUtil_getInstance();
        jtemp11 = StringValidationUtil_getInstance();
        if (!jtemp10.isEmpty(mouseYString) && jtemp11.isNumber(mouseYString)) {
            
            ((Point)((void * (*)(void *))JR_method(this.mouseActionScriptInputInterface, "getPoint"))(this.mouseActionScriptInputInterface)).y = Integer_parseInt_1(mouseYString);
        }
        ((void (*)(void *))JR_method(this.mouseActionScriptInputInterface, "log"))(this.mouseActionScriptInputInterface);
   }
   virtual JDialog getMouseActionJDialog()
   {
        return this.mouseActionJDialog;
   }
   virtual void setMouseActionJDialog(JDialog mouseActionJDialog)
   {
        this.mouseActionJDialog = mouseActionJDialog;
   }
   void initComponents()
   {
      CommonPhoneStrings jtemp13;
      CommonPhoneStrings jtemp14;
      CommonPhoneStrings jtemp15;
      CommonPhoneStrings jtemp16;
        GroupLayout mouseActionJDialogLayout;
        GroupLayout layout;
        this.mouseActionJDialog = (JDialog { }).jinit_JDialog_0();
        this.titleJLabel = (JLabel { }).jinit_JLabel_0();
        this.okJButton = (JButton { }).jinit_JButton_0();
        this.jLabel2 = (JLabel { }).jinit_JLabel_0();
        this.jLabel3 = (JLabel { }).jinit_JLabel_0();
        this.button1JCheckBox = (JCheckBox { }).jinit_JCheckBox_0();
        this.button2JCheckBox = (JCheckBox { }).jinit_JCheckBox_0();
        this.jLabel4 = (JLabel { }).jinit_JLabel_0();
        this.mouseXJTextField = (JTextField { }).jinit_JTextField_0();
        this.jLabel5 = (JLabel { }).jinit_JLabel_0();
        this.mouseYJTextField = (JTextField { }).jinit_JTextField_0();
        this.inputTypeJLabel = (JLabel { }).jinit_JLabel_0();
        this.inputAutomationTypeJComboBox = (JComboBox { }).jinit_JComboBox_0();
        this.jLabel6 = (JLabel { }).jinit_JLabel_0();
        this.mouseDelayJTextField = (JTextField { }).jinit_JTextField_0();
        this.mouseActionJButton = (JButton { }).jinit_JButton_0();
        this.jLabel1 = (JLabel { }).jinit_JLabel_0();
        this.mouseActionJDialog.setMinimumSize((Dimension { }).jinit_Dimension_2(275, 185));
        this.titleJLabel.setText(JR_lit("Mouse Input Options"));
        this.okJButton.setText(JR_lit("OK"));
        this.okJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel2.setText(JR_lit("Buttons:"));
        this.jLabel3.setText(JR_lit("Move To:"));
        jtemp13 = CommonPhoneStrings_getInstance();
        this.button1JCheckBox.setText(jtemp13.ONE);
        this.button1JCheckBox.setBorder(BorderFactory_createEmptyBorder(0, 0, 0, 0));
        this.button1JCheckBox.setMargin((Insets { }).jinit_Insets_4(0, 0, 0, 0));
        jtemp14 = CommonPhoneStrings_getInstance();
        this.button2JCheckBox.setText(jtemp14.TWO);
        this.button2JCheckBox.setBorder(BorderFactory_createEmptyBorder(0, 0, 0, 0));
        this.button2JCheckBox.setMargin((Insets { }).jinit_Insets_4(0, 0, 0, 0));
        this.button2JCheckBox.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel4.setText(JR_lit("x:"));
        jtemp15 = CommonPhoneStrings_getInstance();
        this.mouseXJTextField.setText(jtemp15.ZERO);
        this.jLabel5.setText(JR_lit("y:"));
        jtemp16 = CommonPhoneStrings_getInstance();
        this.mouseYJTextField.setText(jtemp16.ZERO);
        this.inputTypeJLabel.setText(JR_lit("Input Type:"));
        this.jLabel6.setText(JR_lit("Delay:"));
        this.mouseDelayJTextField.setText(JR_lit("100"));
        mouseActionJDialogLayout = (GroupLayout { }).jinit_GroupLayout_1(this.mouseActionJDialog.getContentPane());
        
        this.mouseActionJDialog.getContentPane().setLayout(mouseActionJDialogLayout);
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        mouseActionJDialogLayout.setHorizontalGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(mouseActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.inputTypeJLabel).addGroup(GroupLayout_Alignment.TRAILING, mouseActionJDialogLayout.createSequentialGroup().addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(GroupLayout_Alignment.TRAILING, mouseActionJDialogLayout.createSequentialGroup().addComponent(this.jLabel2).addGap(25, 25, 25)).addGroup(mouseActionJDialogLayout.createSequentialGroup().addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.jLabel3).addComponent(this.jLabel6)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED))).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.mouseDelayJTextField, GroupLayout_Alignment.TRAILING, GroupLayout_DEFAULT_SIZE, 154, (Short_jclinit(), Short_MAX_VALUE)).addGroup(mouseActionJDialogLayout.createSequentialGroup().addComponent(this.titleJLabel).addGap(45, 45, 45)).addGroup(GroupLayout_Alignment.TRAILING, mouseActionJDialogLayout.createSequentialGroup().addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.inputAutomationTypeJComboBox, 0, 154, (Short_jclinit(), Short_MAX_VALUE))).addGroup(mouseActionJDialogLayout.createSequentialGroup().addComponent(this.button1JCheckBox).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.button2JCheckBox)).addGroup(mouseActionJDialogLayout.createSequentialGroup().addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.TRAILING).addGroup(mouseActionJDialogLayout.createSequentialGroup().addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.okJButton)).addGroup(mouseActionJDialogLayout.createSequentialGroup().addComponent(this.jLabel4).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, 5, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.mouseXJTextField, GroupLayout_PREFERRED_SIZE, 59, GroupLayout_PREFERRED_SIZE))).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jLabel5).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.mouseYJTextField, GroupLayout_DEFAULT_SIZE, 62, (Short_jclinit(), Short_MAX_VALUE)))))).addContainerGap()));
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        mouseActionJDialogLayout.setVerticalGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(mouseActionJDialogLayout.createSequentialGroup().addComponent(this.titleJLabel).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.inputTypeJLabel).addComponent(this.inputAutomationTypeJComboBox, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.jLabel2, GroupLayout_PREFERRED_SIZE, 15, GroupLayout_PREFERRED_SIZE).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.button1JCheckBox).addComponent(this.button2JCheckBox))).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel6).addComponent(this.mouseDelayJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel3).addComponent(this.jLabel4).addComponent(this.jLabel5).addComponent(this.mouseYJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.mouseXJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.okJButton).addContainerGap()));
        this.setMinimumSize((Dimension { }).jinit_Dimension_2(100, 0));
        this.mouseActionJButton.setText(JR_lit("Edit"));
        this.mouseActionJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel1.setText(JR_lit("Mouse:"));
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, 36, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.mouseActionJButton)));
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.mouseActionJButton)));
   }
   void button2JCheckBoxActionPerformed(ActionEvent evt)
   {
   }
   void okJButtonActionPerformed(ActionEvent evt)
   {
      JDialog jtemp91;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.update();
            jtemp91 = this.getMouseActionJDialog();
            jtemp91.setVisible(false);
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
   void mouseActionJButtonActionPerformed(ActionEvent evt)
   {
      JDialog jtemp92;
        jtemp92 = this.getMouseActionJDialog();
        jtemp92.setVisible(true);
   }
};


void MouseActionScriptInputJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


