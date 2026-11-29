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
// package org.allbinary.input.automation.actions.script.condition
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
import "AlwaysActionScriptConditionInterface"
import "JDialog"
import "JLabel"
import "JButton"
import "JComboBox"
import "Dimension"
import "ActionListener"
import "ActionEvent"
import "DefaultComboBoxModel"
import "GroupLayout"
import "LayoutStyle"

public class AlwaysActionScriptConditionJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject alwaysActionScriptConditionInterface;
   JButton alwaysActionJButton;
   JDialog alwaysActionJDialog;
   JComboBox alwaysJComboBox;
   JLabel jLabel1;
   JLabel jLabel2;
   JButton okJButton;
   JLabel titleJLabel;

   void jfields_AlwaysActionScriptConditionJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   AlwaysActionScriptConditionJPanel jinit_AlwaysActionScriptConditionJPanel_1(JObject alwaysActionScriptConditionInterface)
   {
      jinit_JPanel_0();
      jfields_AlwaysActionScriptConditionJPanel();
      {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.alwaysActionScriptConditionInterface = alwaysActionScriptConditionInterface;
        this.set_();
      }
      return this;
   }
   void set_()
   {
        if (((bool (*)(void *))JR_method(this.alwaysActionScriptConditionInterface, "isIsOn"))(this.alwaysActionScriptConditionInterface)) {
            this.alwaysJComboBox.setSelectedIndex(0);
        } else {
            this.alwaysJComboBox.setSelectedIndex(1);
        }
        ((void (*)(void *))JR_method(this.alwaysActionScriptConditionInterface, "log"))(this.alwaysActionScriptConditionInterface);
   }
   void update()
   {
        if (this.alwaysJComboBox.getSelectedIndex() == 0) {
            ((void (*)(void *, bool))JR_method(this.alwaysActionScriptConditionInterface, "setIsOn"))(this.alwaysActionScriptConditionInterface, true);
        } else {
            ((void (*)(void *, bool))JR_method(this.alwaysActionScriptConditionInterface, "setIsOn"))(this.alwaysActionScriptConditionInterface, false);
        }
        ((void (*)(void *))JR_method(this.alwaysActionScriptConditionInterface, "log"))(this.alwaysActionScriptConditionInterface);
   }
   virtual JDialog getAlwaysActionJDialog()
   {
        return this.alwaysActionJDialog;
   }
   virtual void setAlwaysActionJDialog(JDialog alwaysActionJDialog)
   {
        this.alwaysActionJDialog = alwaysActionJDialog;
   }
   void initComponents()
   {
        GroupLayout alwaysActionJDialogLayout;
        GroupLayout layout;
        this.alwaysActionJDialog = (JDialog { }).jinit_JDialog_0();
        this.titleJLabel = (JLabel { }).jinit_JLabel_0();
        this.okJButton = (JButton { }).jinit_JButton_0();
        this.jLabel2 = (JLabel { }).jinit_JLabel_0();
        this.alwaysJComboBox = (JComboBox { }).jinit_JComboBox_0();
        this.alwaysActionJButton = (JButton { }).jinit_JButton_0();
        this.jLabel1 = (JLabel { }).jinit_JLabel_0();
        this.alwaysActionJDialog.setMinimumSize((Dimension { }).jinit_Dimension_2(250, 150));
        this.titleJLabel.setText(JR_lit("Always Condition Options"));
        this.okJButton.setText(JR_lit("OK"));
        this.okJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel2.setText(JR_lit("On:"));
        this.alwaysJComboBox.setModel((DefaultComboBoxModel { }).jinit_DefaultComboBoxModel_1(((JString *) JR_arrayOfRef(2, JR_lit("true"), JR_lit("false")))));
        alwaysActionJDialogLayout = (GroupLayout { }).jinit_GroupLayout_1(this.alwaysActionJDialog.getContentPane());
        
        this.alwaysActionJDialog.getContentPane().setLayout(alwaysActionJDialogLayout);
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        alwaysActionJDialogLayout.setHorizontalGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addGap(47, 47, 47).addGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING, false).addGroup(GroupLayout_Alignment.TRAILING, alwaysActionJDialogLayout.createSequentialGroup().addComponent(this.jLabel2).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.alwaysJComboBox, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addComponent(this.titleJLabel))).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addGap(79, 79, 79).addComponent(this.okJButton))).addContainerGap(45, (Short_jclinit(), Short_MAX_VALUE))));
        
        
        
        
        
        
        
        
        
        
        alwaysActionJDialogLayout.setVerticalGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.titleJLabel).addGap(20, 20, 20).addGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.alwaysJComboBox, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.jLabel2)).addGap(15, 15, 15).addComponent(this.okJButton).addContainerGap()));
        this.setMinimumSize((Dimension { }).jinit_Dimension_2(100, 0));
        this.alwaysActionJButton.setText(JR_lit("Edit"));
        this.alwaysActionJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel1.setText(JR_lit("Always:"));
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, 33, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.alwaysActionJButton)));
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.alwaysActionJButton)));
   }
   void okJButtonActionPerformed(ActionEvent evt)
   {
      JDialog jtemp33;
        this.update();
        jtemp33 = this.getAlwaysActionJDialog();
        jtemp33.setVisible(false);
   }
   void alwaysActionJButtonActionPerformed(ActionEvent evt)
   {
      JDialog jtemp34;
        jtemp34 = this.getAlwaysActionJDialog();
        jtemp34.setVisible(true);
   }
};


void AlwaysActionScriptConditionJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


