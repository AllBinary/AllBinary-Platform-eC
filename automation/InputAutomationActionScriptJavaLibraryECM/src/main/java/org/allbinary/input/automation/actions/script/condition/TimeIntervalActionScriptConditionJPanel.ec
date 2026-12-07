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
import "TimeIntervalActionScriptConditionInterface"
import "JTextField"
import "JDialog"
import "JLabel"
import "JButton"
import "Dimension"
import "ActionListener"
import "ActionEvent"
import "GroupLayout"
import "LayoutStyle"

public class TimeIntervalActionScriptConditionJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject timeIntervalActionScriptConditionInterface;
   JLabel jLabel1;
   JLabel jLabel2;
   JButton okJButton;
   JButton timeIntervalActionJButton;
   JDialog timeIntervalActionJDialog;
   JTextField timeIntervalJTextField;
   JLabel titleJLabel;

   void jfields_TimeIntervalActionScriptConditionJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   TimeIntervalActionScriptConditionJPanel jinit_TimeIntervalActionScriptConditionJPanel_1(JObject timeIntervalActionScriptConditionInterface)
   {
      jinit_JPanel_0();
      jfields_TimeIntervalActionScriptConditionJPanel();
      {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.timeIntervalActionScriptConditionInterface = timeIntervalActionScriptConditionInterface;
        this.set_();
      }
      return this;
   }
   void set_()
   {
      JTextField jtemp1;
      TimeDelayHelper jtemp2;
        jtemp2 = ((TimeDelayHelper)((void * (*)(void *))JR_method(this.timeIntervalActionScriptConditionInterface, "getTimeDelayHelper"))(this.timeIntervalActionScriptConditionInterface));
        jtemp1 = this.getTimeIntervalJTextField();
        jtemp1.setText(JR_ofInt(jtemp2.delay));
        ((void (*)(void *))JR_method(this.timeIntervalActionScriptConditionInterface, "log"))(this.timeIntervalActionScriptConditionInterface);
   }
   void update()
   {
      TimeDelayHelper jtemp3;
      JTextField jtemp4;
        jtemp4 = this.getTimeIntervalJTextField();
        jtemp3 = ((TimeDelayHelper)((void * (*)(void *))JR_method(this.timeIntervalActionScriptConditionInterface, "getTimeDelayHelper"))(this.timeIntervalActionScriptConditionInterface));
        jtemp3.delay = Integer_valueOfString(jtemp4.getText());
        ((void (*)(void *))JR_method(this.timeIntervalActionScriptConditionInterface, "log"))(this.timeIntervalActionScriptConditionInterface);
   }
   virtual JTextField getTimeIntervalJTextField()
   {
        return this.timeIntervalJTextField;
   }
   virtual void setTimeIntervalJTextField(JTextField timeIntervalJTextField)
   {
        this.timeIntervalJTextField = timeIntervalJTextField;
   }
   virtual JDialog getTimeIntervalActionJDialog()
   {
        return this.timeIntervalActionJDialog;
   }
   virtual void setTimeIntervalActionJDialog(JDialog timeIntervalActionJDialog)
   {
        this.timeIntervalActionJDialog = timeIntervalActionJDialog;
   }
   void initComponents()
   {
        GroupLayout timeIntervalActionJDialogLayout;
        GroupLayout layout;
        this.timeIntervalActionJDialog = (JDialog { }).jinit_JDialog_0();
        this.titleJLabel = (JLabel { }).jinit_JLabel_0();
        this.okJButton = (JButton { }).jinit_JButton_0();
        this.jLabel2 = (JLabel { }).jinit_JLabel_0();
        this.timeIntervalJTextField = (JTextField { }).jinit_JTextField_0();
        this.timeIntervalActionJButton = (JButton { }).jinit_JButton_0();
        this.jLabel1 = (JLabel { }).jinit_JLabel_0();
        this.timeIntervalActionJDialog.setMinimumSize((Dimension { }).jinit_Dimension_2(250, 150));
        this.titleJLabel.setText(JR_lit("Time Interval Condition Options"));
        this.okJButton.setText(JR_lit("OK"));
        this.okJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel2.setText(JR_lit("Time (ms):"));
        timeIntervalActionJDialogLayout = (GroupLayout { }).jinit_GroupLayout_1(this.timeIntervalActionJDialog.getContentPane());
        
        this.timeIntervalActionJDialog.getContentPane().setLayout(timeIntervalActionJDialogLayout);
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        timeIntervalActionJDialogLayout.setHorizontalGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(timeIntervalActionJDialogLayout.createSequentialGroup().addGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.TRAILING).addGroup(GroupLayout_Alignment.LEADING, timeIntervalActionJDialogLayout.createSequentialGroup().addGap(82, 82, 82).addComponent(this.okJButton)).addGroup(GroupLayout_Alignment.LEADING, timeIntervalActionJDialogLayout.createSequentialGroup().addGap(32, 32, 32).addGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(timeIntervalActionJDialogLayout.createSequentialGroup().addComponent(this.jLabel2).addGap(16, 16, 16).addComponent(this.timeIntervalJTextField, GroupLayout_DEFAULT_SIZE, 85, Short_MAX_VALUE)).addComponent(this.titleJLabel)))).addContainerGap(36, Short_MAX_VALUE)));
        
        
        
        
        
        
        
        
        
        
        timeIntervalActionJDialogLayout.setVerticalGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(timeIntervalActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.titleJLabel).addGap(20, 20, 20).addGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel2).addComponent(this.timeIntervalJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addGap(15, 15, 15).addComponent(this.okJButton).addContainerGap()));
        this.setMinimumSize((Dimension { }).jinit_Dimension_2(100, 0));
        this.timeIntervalActionJButton.setText(JR_lit("Edit"));
        this.timeIntervalActionJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel1.setText(JR_lit("Time Interval:"));
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, GroupLayout_DEFAULT_SIZE, Short_MAX_VALUE).addComponent(this.timeIntervalActionJButton)));
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.timeIntervalActionJButton)));
   }
   void okJButtonActionPerformed(ActionEvent evt)
   {
      JDialog jtemp37;
        this.update();
        jtemp37 = this.getTimeIntervalActionJDialog();
        jtemp37.setVisible(false);
   }
   void timeIntervalActionJButtonActionPerformed(ActionEvent evt)
   {
      JDialog jtemp38;
        jtemp38 = this.getTimeIntervalActionJDialog();
        jtemp38.setVisible(true);
   }
};


void TimeIntervalActionScriptConditionJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


