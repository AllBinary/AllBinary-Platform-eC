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
// package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Panel"
import "LogUtil"
import "GenericProfileActionJPanel"
import "ProfileActionScriptConditionInterface"
import "JButton"
import "GridLayout"
import "ActionListener"
import "ActionEvent"
import "GenericProfileAction"

public class RemoveActionScriptItemJPanel : Panel
{
public:
   LogUtil logUtil;
   GenericProfileActionJPanel genericProfileActionJPanel;
   JObject profileActionScriptConditionInterface;
   JButton removeJButton;

   void jfields_RemoveActionScriptItemJPanel()
   {
    this.logUtil = LogUtil_getInstance();
   }
   RemoveActionScriptItemJPanel jinit_RemoveActionScriptItemJPanel_2(GenericProfileActionJPanel genericProfileActionJPanel, JObject profileActionScriptConditionInterface)
   {
      jinit_Panel_0();
      jfields_RemoveActionScriptItemJPanel();
      {
        this.initComponents();
        this.genericProfileActionJPanel = genericProfileActionJPanel;
        this.profileActionScriptConditionInterface = profileActionScriptConditionInterface;
      }
      return this;
   }
   void initComponents()
   {
        this.removeJButton = (JButton { }).jinit_JButton_0();
        this.setLayout((GridLayout { }).jinit_GridLayout_0());
        this.removeJButton.setText(JR_lit("Remove"));
        this.removeJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.add(this.removeJButton);
   }
   void removeJButtonActionPerformed(ActionEvent evt)
   {
      GenericProfileActionScript jtemp1;
        GenericProfileAction genericProfileAction;
        genericProfileAction = this.genericProfileActionJPanel.getGenericProfileAction();
        if (genericProfileAction == null) {
            this.logUtil.putF(JR_lit("GenericProfileAction was null"), this, JR_lit("removeJButtonActionPerformed"));
            return;
        }
        jtemp1 = genericProfileAction.getGenericProfileActionScript();
        jtemp1.removeCondition(this.profileActionScriptConditionInterface);
        this.genericProfileActionJPanel.updateProfileActionUI();
   }
};


void RemoveActionScriptItemJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


