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
// package org.allbinary.input.automation.actions.script
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DefaultMutableTreeNode"
import "ProfileActionScriptItemInterface"
import "ActionListener"
import "LogUtil"
import "CommonStrings"
import "JPopupMenu"
import "Node"
import "JMenuItem"
import "ActionEvent"

public class ProfileActionScriptItem : DefaultMutableTreeNode
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JPopupMenu jPopupMenu;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ProfileActionScriptItemInterface") || !strcmp(jname, "ActionListener") || DefaultMutableTreeNode::jimplements(jname);
   }

   void jfields_ProfileActionScriptItem()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   ProfileActionScriptItem jinit_ProfileActionScriptItem_2(JString label, Node node)
   {
      {
        jinit_DefaultMutableTreeNode_1(label);
        jfields_ProfileActionScriptItem();
        this.init();
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Label: ")), JR_ofString(label)), this, this.commonStrings.CONSTRUCTOR);
      }
      return this;
   }
   ProfileActionScriptItem jinit_ProfileActionScriptItem_1(JString label)
   {
      {
        jinit_DefaultMutableTreeNode_1(label);
        jfields_ProfileActionScriptItem();
        this.init();
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Label: ")), JR_ofString(label)), this, this.commonStrings.CONSTRUCTOR);
      }
      return this;
   }
   void init()
   {
      JPopupMenu jtemp1;
      JPopupMenu jtemp2;
        JMenuItem jMenuItemEdit;
        JMenuItem jMenuItemDelete;
        this.setJPopupMenu((JPopupMenu { }).jinit_JPopupMenu_0());
        jMenuItemEdit = (JMenuItem { }).jinit_JMenuItem_1((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_EDIT));
        jMenuItemDelete = (JMenuItem { }).jinit_JMenuItem_1((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_DELETE));
        jMenuItemEdit.addActionListener(this);
        jMenuItemDelete.addActionListener(this);
        jtemp1 = this.getJPopupMenu();
        jtemp1.add(jMenuItemEdit);
        jtemp2 = this.getJPopupMenu();
        jtemp2.add(jMenuItemDelete);
   }
   virtual void process(Long frame)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JPopupMenu getJPopupMenu()
   {
        return this.jPopupMenu;
   }
   virtual void showDialog()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void actionPerformed(ActionEvent actionEvent)
   {
        
        if (actionEvent.getActionCommand().compareTo((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_EDIT)) == 0) {
            this.showDialog();
        }
   }
   virtual void setJPopupMenu(JPopupMenu jPopupMenu)
   {
        this.jPopupMenu = jPopupMenu;
   }
};

JString ProfileActionScriptItem_EDIT;
JString ProfileActionScriptItem_DELETE;
JString ProfileActionScriptItem_NEW_CONDITION;
JString ProfileActionScriptItem_NEW_INPUT;
JString ProfileActionScriptItem_NEW_OUTPUT;
JString ProfileActionScriptItem_NEW_COLOR_AT;
JString ProfileActionScriptItem_NEW_TIME_INTERVAL;
JString ProfileActionScriptItem_NEW_ALWAYS;
JString ProfileActionScriptItem_NEW_KEY_INPUT;
JString ProfileActionScriptItem_NEW_MOUSE_INPUT;
JString ProfileActionScriptItem_NEW_JOYSTICK_INPUT;
JString ProfileActionScriptItem_NEW_IMAGE_OUTPUT;

void ProfileActionScriptItem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ProfileActionScriptItem_EDIT = JR_lit("Edit");
   
   ProfileActionScriptItem_DELETE = JR_lit("Delete");
   
   ProfileActionScriptItem_NEW_CONDITION = JR_lit("New Condition");
   
   ProfileActionScriptItem_NEW_INPUT = JR_lit("New Input");
   
   ProfileActionScriptItem_NEW_OUTPUT = JR_lit("New Output");
   
   ProfileActionScriptItem_NEW_COLOR_AT = JR_lit("Color At");
   
   ProfileActionScriptItem_NEW_TIME_INTERVAL = JR_lit("Time Interval");
   
   ProfileActionScriptItem_NEW_ALWAYS = JR_lit("Always On/Off");
   
   ProfileActionScriptItem_NEW_KEY_INPUT = JR_lit("Key");
   
   ProfileActionScriptItem_NEW_MOUSE_INPUT = JR_lit("Mouse");
   
   ProfileActionScriptItem_NEW_JOYSTICK_INPUT = JR_lit("Joystick");
   
   ProfileActionScriptItem_NEW_IMAGE_OUTPUT = JR_lit("Image");
}


