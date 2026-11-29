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
import "JTreeInterface"
import "LogUtil"
import "CommonStrings"
import "DefaultMutableTreeNode"
import "GenericProfileActionScript"
import "DefaultTreeModel"
import "JTree"
import "JScrollPane"
import "GridLayout"
import "Dimension"
import "MouseAdapter"
import "MouseEvent"
import "TreePath"
import "CustomTreeNodeInterface"
import "JPopupMenu"
import "JComponent"

public class GenericProfileActionScriptJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   DefaultMutableTreeNode defaultMutableTreeNode;
   GenericProfileActionScript genericProfileActionScript;
   JTree actionScriptJTree;
   JScrollPane jScrollPane1;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "JTreeInterface") || JPanel::jimplements(jname);
   }

   void jfields_GenericProfileActionScriptJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.defaultMutableTreeNode = (DefaultMutableTreeNode { }).jinit_DefaultMutableTreeNode_1(JR_lit("Root"));
   }
   GenericProfileActionScriptJPanel jinit_GenericProfileActionScriptJPanel_0()
   {
      jinit_JPanel_0();
      jfields_GenericProfileActionScriptJPanel();
      {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
      }
      return this;
   }
   virtual void updateJTree()
   {
      JTree jtemp1;
        DefaultTreeModel defaultTreeModel;
        defaultTreeModel = (DefaultTreeModel { }).jinit_DefaultTreeModel_1(this.getGenericProfileActionScript());
        jtemp1 = this.getActionScriptJTree();
        jtemp1.setModel(defaultTreeModel);
        this.repaint();
        this.logUtil.putF(JR_lit("Updated UI"), this, JR_lit("updateJTree"));
   }
   virtual GenericProfileActionScript getGenericProfileActionScript()
   {
        return this.genericProfileActionScript;
   }
   virtual void setGenericProfileActionScript(GenericProfileActionScript genericProfileActionScript)
   {
        this.genericProfileActionScript = genericProfileActionScript;
   }
   virtual JTree getActionScriptJTree()
   {
        return this.actionScriptJTree;
   }
   virtual void setActionScriptJTree(JTree actionScriptJTree)
   {
        this.actionScriptJTree = actionScriptJTree;
   }
   void initComponents()
   {
        this.jScrollPane1 = (JScrollPane { }).jinit_JScrollPane_0();
        this.actionScriptJTree = (JTree { }).jinit_JTree_0();
        this.setLayout((GridLayout { }).jinit_GridLayout_2(1, 0));
        this.actionScriptJTree.setPreferredSize((Dimension { }).jinit_Dimension_2(500, 500));
        this.actionScriptJTree.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.jScrollPane1.setViewportView(this.actionScriptJTree);
        this.add(this.jScrollPane1);
   }
   void actionScriptJTreeMouseReleased(MouseEvent evt)
   {
      JTree jtemp2;
        int button;
        button = evt.getButton();
        if (button == MouseEvent_BUTTON3) {
            TreePath treePath;
            jtemp2 = this.getActionScriptJTree();
            treePath = jtemp2.getSelectionPath();
            if (treePath != null) {
                JObject anyType;
                anyType = treePath.getLastPathComponent();
                if (JR_implements(anyType, "CustomTreeNodeInterface")) {
                    JObject customTreeNodeInterface;
                    JPopupMenu jPopupMenu;
                    customTreeNodeInterface = ((JObject)(anyType));
                    jPopupMenu = ((JPopupMenu)((void * (*)(void *))JR_method(customTreeNodeInterface, "getJPopupMenu"))(customTreeNodeInterface));
                    jPopupMenu.show(((JComponent)(evt.getSource())), evt.getX(), evt.getY());
                }
            }
        }
   }
   void actionScriptJTreeMouseClicked(MouseEvent evt)
   {
   }
};


void GenericProfileActionScriptJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


