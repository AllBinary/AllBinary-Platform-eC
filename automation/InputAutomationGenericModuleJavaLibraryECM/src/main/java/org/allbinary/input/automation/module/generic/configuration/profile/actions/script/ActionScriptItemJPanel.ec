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
import "JPanel"
import "GridLayout"
import "GroupLayout"
import "Dimension"
import "LayoutStyle"

public class ActionScriptItemJPanel : JPanel
{
public:
   JPanel childActionScriptConditionJPanel;
   JPanel newActionScriptConditionJPanel;
   JPanel newActionScriptInputJPanel;
   JPanel removeJPanel;
   JPanel scriptItemJPanel;
   ActionScriptItemJPanel jinit_ActionScriptItemJPanel_0()
   {
      jinit_JPanel_0();
      {
        this.initComponents();
      }
      return this;
   }
   virtual JPanel getNewActionScriptInputJPanel()
   {
        return this.newActionScriptInputJPanel;
   }
   virtual void setNewActionScriptInputJPanel(JPanel newActionScriptInputJPanel)
   {
        this.newActionScriptInputJPanel = newActionScriptInputJPanel;
   }
   virtual JPanel getRemoveJPanel()
   {
        return this.removeJPanel;
   }
   virtual void setRemoveJPanel(JPanel removeJPanel)
   {
        this.removeJPanel = removeJPanel;
   }
   virtual JPanel getScriptItemJPanel()
   {
        return this.scriptItemJPanel;
   }
   virtual void setScriptItemJPanel(JPanel scriptItemJPanel)
   {
        this.scriptItemJPanel = scriptItemJPanel;
   }
   virtual JPanel getNewActionScriptConditionJPanel()
   {
        return this.newActionScriptConditionJPanel;
   }
   virtual void setNewActionScriptConditionJPanel(JPanel newActionScriptConditionJPanel)
   {
        this.newActionScriptConditionJPanel = newActionScriptConditionJPanel;
   }
   virtual JPanel getChildActionScriptConditionJPanel()
   {
        return this.childActionScriptConditionJPanel;
   }
   virtual void setChildActionScriptConditionJPanel(JPanel childActionScriptConditionJPanel)
   {
        this.childActionScriptConditionJPanel = childActionScriptConditionJPanel;
   }
   void initComponents()
   {
        GroupLayout childActionScriptConditionJPanelLayout;
        GroupLayout layout;
        this.newActionScriptInputJPanel = (JPanel { }).jinit_JPanel_0();
        this.childActionScriptConditionJPanel = (JPanel { }).jinit_JPanel_0();
        this.newActionScriptConditionJPanel = (JPanel { }).jinit_JPanel_0();
        this.scriptItemJPanel = (JPanel { }).jinit_JPanel_0();
        this.removeJPanel = (JPanel { }).jinit_JPanel_0();
        this.newActionScriptInputJPanel.setLayout((GridLayout { }).jinit_GridLayout_2(1, 0));
        childActionScriptConditionJPanelLayout = (GroupLayout { }).jinit_GroupLayout_1(this.childActionScriptConditionJPanel);
        this.childActionScriptConditionJPanel.setLayout(childActionScriptConditionJPanelLayout);
        
        childActionScriptConditionJPanelLayout.setHorizontalGroup(childActionScriptConditionJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 229, (Short_jclinit(), Short_MAX_VALUE)));
        
        childActionScriptConditionJPanelLayout.setVerticalGroup(childActionScriptConditionJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 8, (Short_jclinit(), Short_MAX_VALUE)));
        this.newActionScriptConditionJPanel.setLayout((GridLayout { }).jinit_GridLayout_2(1, 0));
        this.scriptItemJPanel.setLayout((GridLayout { }).jinit_GridLayout_2(1, 1));
        this.removeJPanel.setLayout((GridLayout { }).jinit_GridLayout_2(1, 1));
        this.removeJPanel.setMinimumSize((Dimension { }).jinit_Dimension_2(30, 20));
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.scriptItemJPanel, GroupLayout_PREFERRED_SIZE, 167, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.removeJPanel, GroupLayout_DEFAULT_SIZE, 56, (Short_jclinit(), Short_MAX_VALUE))).addComponent(this.newActionScriptInputJPanel, GroupLayout_DEFAULT_SIZE, 229, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.newActionScriptConditionJPanel, GroupLayout_DEFAULT_SIZE, 229, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.childActionScriptConditionJPanel, GroupLayout_DEFAULT_SIZE, GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)));
        
        
        
        
        
        
        
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.scriptItemJPanel, GroupLayout_DEFAULT_SIZE, 31, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.removeJPanel, GroupLayout_Alignment.TRAILING, GroupLayout_DEFAULT_SIZE, 31, (Short_jclinit(), Short_MAX_VALUE))).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.childActionScriptConditionJPanel, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.newActionScriptConditionJPanel, GroupLayout_PREFERRED_SIZE, 28, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.newActionScriptInputJPanel, GroupLayout_PREFERRED_SIZE, 30, GroupLayout_PREFERRED_SIZE)));
   }
};


void ActionScriptItemJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


