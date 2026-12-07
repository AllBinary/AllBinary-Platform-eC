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
// package org.allbinary.input.automation.module.generic.configuration.profile.actions
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "LogUtil"
import "GenericProfileAction"
import "GenericProfileActionScriptJPanel"
import "JTreeInterfaceFactory"
import "GroupLayout"
import "JScrollPane"
import "JLabel"
import "JButton"
import "Dimension"
import "ActionListener"
import "ActionEvent"
import "LayoutStyle"
import "TimeIntervalActionScriptCondition"
import "ProfileActionScriptConditionInterface"
import "AlwaysActionScriptCondition"
import "ColorAtActionScriptCondition"

public class GenericProfileActionJPanel : JPanel
{
public:
   LogUtil logUtil;
   GenericProfileAction genericProfileAction;
   GenericProfileActionScriptJPanel genericProfileActionScriptJPanel;
   JPanel blankProfileActionScriptJPanel;
   JScrollPane genericProfileActionScriptJScrollPane;
   JLabel ifJLabel;
   JButton newAlwaysJButton;
   JButton newColorAtJButton;
   JButton newTimeIntervalJButton;

   void jfields_GenericProfileActionJPanel()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GenericProfileActionJPanel jinit_GenericProfileActionJPanel_0()
   {
      jinit_JPanel_0();
      jfields_GenericProfileActionJPanel();
      {
        this.initComponents();
      }
      return this;
   }
   virtual void updateProfileActionUI()
   {
      JTreeInterfaceFactory jtemp1;
      GenericProfileActionScriptJPanel jtemp2;
      GenericProfileAction jtemp3;
      GenericProfileActionScriptJPanel jtemp4;
        GenericProfileActionScriptJPanel genericProfileActionScriptJPanel;
        GroupLayout layout;
        this.blankProfileActionScriptJPanel.removeAll();
        genericProfileActionScriptJPanel = (GenericProfileActionScriptJPanel { }).jinit_GenericProfileActionScriptJPanel_0();
        jtemp1 = JTreeInterfaceFactory_getInstance();
        jtemp1.set_(genericProfileActionScriptJPanel);
        this.setGenericProfileActionScriptJPanel(genericProfileActionScriptJPanel);
        jtemp3 = this.getGenericProfileAction();
        jtemp2 = this.getGenericProfileActionScriptJPanel();
        jtemp2.setGenericProfileActionScript(jtemp3.getGenericProfileActionScript());
        jtemp4 = this.getGenericProfileActionScriptJPanel();
        jtemp4.updateJTree();
        layout = ((GroupLayout)(this.blankProfileActionScriptJPanel.getLayout()));
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 395, Short_MAX_VALUE).addComponent(this.getGenericProfileActionScriptJPanel(), GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE));
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 256, Short_MAX_VALUE).addComponent(this.getGenericProfileActionScriptJPanel(), GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE));
        this.logUtil.putF(JR_lit("Updated UI"), this, JR_lit("updateUI"));
   }
   virtual GenericProfileAction getGenericProfileAction()
   {
        return this.genericProfileAction;
   }
   virtual void setGenericProfileAction(GenericProfileAction genericProfileAction)
   {
        this.genericProfileAction = genericProfileAction;
   }
   virtual GenericProfileActionScriptJPanel getGenericProfileActionScriptJPanel()
   {
        return this.genericProfileActionScriptJPanel;
   }
   virtual void setGenericProfileActionScriptJPanel(GenericProfileActionScriptJPanel genericProfileActionScriptJPanel)
   {
        this.genericProfileActionScriptJPanel = genericProfileActionScriptJPanel;
   }
   void initComponents()
   {
        GroupLayout blankProfileActionScriptJPanelLayout;
        GroupLayout layout;
        this.genericProfileActionScriptJScrollPane = (JScrollPane { }).jinit_JScrollPane_0();
        this.blankProfileActionScriptJPanel = (JPanel { }).jinit_JPanel_0();
        this.ifJLabel = (JLabel { }).jinit_JLabel_0();
        this.newColorAtJButton = (JButton { }).jinit_JButton_0();
        this.newTimeIntervalJButton = (JButton { }).jinit_JButton_0();
        this.newAlwaysJButton = (JButton { }).jinit_JButton_0();
        this.setMinimumSize((Dimension { }).jinit_Dimension_2(440, 275));
        this.setPreferredSize((Dimension { }).jinit_Dimension_2(440, 275));
        this.genericProfileActionScriptJScrollPane.setPreferredSize((Dimension { }).jinit_Dimension_2(474, 270));
        this.blankProfileActionScriptJPanel.setMinimumSize((Dimension { }).jinit_Dimension_2(400, 200));
        blankProfileActionScriptJPanelLayout = (GroupLayout { }).jinit_GroupLayout_1(this.blankProfileActionScriptJPanel);
        this.blankProfileActionScriptJPanel.setLayout(blankProfileActionScriptJPanelLayout);
        
        blankProfileActionScriptJPanelLayout.setHorizontalGroup(blankProfileActionScriptJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 9996, Short_MAX_VALUE));
        
        blankProfileActionScriptJPanelLayout.setVerticalGroup(blankProfileActionScriptJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 9967, Short_MAX_VALUE));
        this.genericProfileActionScriptJScrollPane.setViewportView(this.blankProfileActionScriptJPanel);
        this.ifJLabel.setText(JR_lit("Conditions:"));
        this.newColorAtJButton.setText(JR_lit("Color Range At"));
        this.newColorAtJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.newTimeIntervalJButton.setText(JR_lit("Time Interval"));
        this.newTimeIntervalJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.newAlwaysJButton.setText(JR_lit("Always On/Off"));
        this.newAlwaysJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        
        
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.ifJLabel).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.newColorAtJButton).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.newTimeIntervalJButton).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.newAlwaysJButton).addContainerGap(61, Short_MAX_VALUE)).addComponent(this.genericProfileActionScriptJScrollPane, GroupLayout_DEFAULT_SIZE, 440, Short_MAX_VALUE));
        
        
        
        
        
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.ifJLabel, GroupLayout_PREFERRED_SIZE, 14, GroupLayout_PREFERRED_SIZE).addComponent(this.newColorAtJButton).addComponent(this.newTimeIntervalJButton).addComponent(this.newAlwaysJButton)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.genericProfileActionScriptJScrollPane, GroupLayout_DEFAULT_SIZE, 246, Short_MAX_VALUE)));
   }
   void newTimeIntervalJButtonActionPerformed(ActionEvent evt)
   {
      GenericProfileActionScript jtemp29;
      GenericProfileAction jtemp30;
        this.logUtil.putF(JR_lit("New Time Interval Action Condition"), this, JR_lit("newTimeIntervalJButtonActionPerformed"));
        jtemp30 = this.getGenericProfileAction();
        jtemp29 = jtemp30.getGenericProfileActionScript();
        jtemp29.addCondition(((JObject)((TimeIntervalActionScriptCondition { }).jinit_TimeIntervalActionScriptCondition_0())));
        this.updateProfileActionUI();
   }
   void newAlwaysJButtonActionPerformed(ActionEvent evt)
   {
      GenericProfileActionScript jtemp31;
      GenericProfileAction jtemp32;
        this.logUtil.putF(JR_lit("New EveryTime Action Condition"), this, JR_lit("newEveryTimeJButtonActionPerformed"));
        jtemp32 = this.getGenericProfileAction();
        jtemp31 = jtemp32.getGenericProfileActionScript();
        jtemp31.addCondition(((JObject)((AlwaysActionScriptCondition { }).jinit_AlwaysActionScriptCondition_0())));
        this.updateProfileActionUI();
   }
   void newColorAtJButtonActionPerformed(ActionEvent evt)
   {
      GenericProfileActionScript jtemp33;
      GenericProfileAction jtemp34;
        this.logUtil.putF(JR_lit("New Color At Action Condition"), this, JR_lit("newColorAtJButtonActionPerformed"));
        jtemp34 = this.getGenericProfileAction();
        jtemp33 = jtemp34.getGenericProfileActionScript();
        jtemp33.addCondition(((JObject)((ColorAtActionScriptCondition { }).jinit_ColorAtActionScriptCondition_0())));
        this.updateProfileActionUI();
   }
};


void GenericProfileActionJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


