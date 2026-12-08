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
// package org.allbinary.graphics.j2me.workarea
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
import "DefaultMutableTreeNode"
import "JTree"
import "BasicArrayList"
import "BasicArrayListD"
import "MutableTreeNode"
import "MouseAdapter"
import "MouseEvent"
import "TreePath"
import "MyGraphicItemEventService"
import "MyGraphicItemEvent"
import "MyGraphicItemEventSource"
import "MyCanvasEventService"
import "MyCanvasEvent"
import "MyCanvasEventSource"
import "CanvasTreeLabel"
import "JPopupMenu"
import "JMenuItem"
import "JScrollPane"
import "PopupMenuListener"
import "PopupMenuEvent"
import "GridLayout"

public class WorkAreaJTreeJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   DefaultMutableTreeNode rootTreeNode;
   JTree workAreaJTree;
   BasicArrayList highlightedBasicArrayList;
   JMenuItem copyJMenuItem;
   JMenuItem deleteJMenuItem;
   JPopupMenu itemJPopupMenu;
   JScrollPane itemJScrollPane1;
   JMenuItem rotateJMenuItem;
   JPanel workAreaPropertiesJPanel;

   void jfields_WorkAreaJTreeJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   WorkAreaJTreeJPanel jinit_WorkAreaJTreeJPanel_1(JString workAreaName)
   {
      jinit_JPanel_0();
      jfields_WorkAreaJTreeJPanel();
      {
        this.initComponents();
        this.rootTreeNode = (DefaultMutableTreeNode { }).jinit_DefaultMutableTreeNode_1(workAreaName);
        this.workAreaPropertiesJPanel.removeAll();
        this.updateTree();
        this.highlightedBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   virtual void add(MutableTreeNode treeNode)
   {
        this.rootTreeNode.add(treeNode);
   }
   virtual void updateTree()
   {
        this.workAreaJTree = (JTree { }).jinit_JTree_1(this.rootTreeNode);
        this.workAreaJTree.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.workAreaPropertiesJPanel.removeAll();
        this.workAreaPropertiesJPanel.add(this.workAreaJTree);
   }
   virtual BasicArrayList getNode_1_TreePathA(TreePath * treePathArray)
   {
        BasicArrayList basicArrayList;
        basicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        if (treePathArray != null) {
            { int index; for (index = 0; index < JR_len(treePathArray); index++) {
                basicArrayList.add(this.getNode_1_TreePathA(treePathArray[index]));
            } }
        }
        return basicArrayList;
   }
   virtual DefaultMutableTreeNode getNode_1_TreePath(TreePath treePath)
   {
        if (treePath != null) {
            JObject * obj;
            obj = treePath.getPath();
            if (obj != null) {
                DefaultMutableTreeNode node;
                node = ((DefaultMutableTreeNode)(obj[JR_len(obj) - 1]));
                return node;
            }
        }
        return null;
   }
   virtual void deselectAll()
   {
        int size;
        size = this.highlightedBasicArrayList.size();
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("size: ")), JR_ofInt(size)), this, JR_lit("deselectAll"));
        { int index; for (index = 0; index < size; index++) {
            DefaultMutableTreeNode node;
            node = ((DefaultMutableTreeNode)(this.highlightedBasicArrayList.get_(index)));
            MyGraphicItemEventService_fire((MyGraphicItemEvent { }).jinit_MyGraphicItemEvent_1(((JObject)((MyGraphicItemEventSource { }).jinit_MyGraphicItemEventSource_2((MyGraphicItemEventService_jclinit(), MyGraphicItemEventService_DESELECT), node)))));
        } }
        this.highlightedBasicArrayList.clear();
   }
   virtual void selectGraphicItem(DefaultMutableTreeNode node)
   {
        this.highlightedBasicArrayList.add(node);
        MyGraphicItemEventService_fire((MyGraphicItemEvent { }).jinit_MyGraphicItemEvent_1(((JObject)((MyGraphicItemEventSource { }).jinit_MyGraphicItemEventSource_2((MyGraphicItemEventService_jclinit(), MyGraphicItemEventService_SELECT), node)))));
   }
   virtual void removeGraphicItem(DefaultMutableTreeNode node)
   {
        MyGraphicItemEventService_fire((MyGraphicItemEvent { }).jinit_MyGraphicItemEvent_1(((JObject)((MyGraphicItemEventSource { }).jinit_MyGraphicItemEventSource_2((MyGraphicItemEventService_jclinit(), MyGraphicItemEventService_DELETE), node)))));
   }
   virtual void removeCanvas(DefaultMutableTreeNode node)
   {
        MyCanvasEventService_fire((MyCanvasEvent { }).jinit_MyCanvasEvent_1(((JObject)((MyCanvasEventSource { }).jinit_MyCanvasEventSource_2((MyCanvasEventService_jclinit(), MyCanvasEventService_DELETE), node)))));
   }
   virtual void remove(TreePath treePath)
   {
        DefaultMutableTreeNode node;
        DefaultMutableTreeNode parent;
        node = this.getNode_1_TreePath(treePath);
        if (node != null) {
            if (JR_isA(node.getUserObject(), class(CanvasTreeLabel))) {
                this.removeCanvas(node);
            } else {
                this.removeGraphicItem(node);
            }
        }
        parent = ((DefaultMutableTreeNode)(node.getParent()));
        parent.remove(node);
   }
   void copy_0()
   {
        TreePath treePath;
        treePath = this.workAreaJTree.getSelectionPath();
        this.copy_1(treePath);
        this.updateTree();
        this.expand_0();
        this.repaint();
   }
   void copy_1(TreePath treePath)
   {
        DefaultMutableTreeNode node;
        node = this.getNode_1_TreePath(treePath);
        if (node != null) {
            if (JR_isA(node.getUserObject(), class(CanvasTreeLabel))) {
                MyCanvasEventService_fire((MyCanvasEvent { }).jinit_MyCanvasEvent_1(((JObject)((MyCanvasEventSource { }).jinit_MyCanvasEventSource_2((MyCanvasEventService_jclinit(), MyCanvasEventService_DUPLICATE), node)))));
            } else {
                MyGraphicItemEventService_fire((MyGraphicItemEvent { }).jinit_MyGraphicItemEvent_1(((JObject)((MyGraphicItemEventSource { }).jinit_MyGraphicItemEventSource_2((MyGraphicItemEventService_jclinit(), MyGraphicItemEventService_DUPLICATE), node)))));
            }
        }
   }
   virtual void rotate(TreePath treePath, double angle)
   {
        DefaultMutableTreeNode node;
        node = this.getNode_1_TreePath(treePath);
        if (node != null) {
            if (JR_isA(node.getUserObject(), class(CanvasTreeLabel))) {
                MyCanvasEventService_fire((MyCanvasEvent { }).jinit_MyCanvasEvent_1(((JObject)((MyCanvasEventSource { }).jinit_MyCanvasEventSource_3((MyCanvasEventService_jclinit(), MyCanvasEventService_ROTATE), angle, node)))));
            } else {
                MyGraphicItemEventService_fire((MyGraphicItemEvent { }).jinit_MyGraphicItemEvent_1(((JObject)((MyGraphicItemEventSource { }).jinit_MyGraphicItemEventSource_3((MyGraphicItemEventService_jclinit(), MyGraphicItemEventService_ROTATE), angle, node)))));
            }
        }
   }
   virtual MutableTreeNode getRootTreeNode()
   {
        return this.rootTreeNode;
   }
   virtual void expand_0()
   {
        this.workAreaJTree.expandRow(0);
        this.workAreaJTree.expandRow(1);
   }
   virtual void expand_1(TreePath treePath)
   {
        this.workAreaJTree.expandPath(treePath);
   }
   void initComponents()
   {
        this.itemJPopupMenu = (JPopupMenu { }).jinit_JPopupMenu_0();
        this.deleteJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.copyJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.rotateJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.itemJScrollPane1 = (JScrollPane { }).jinit_JScrollPane_0();
        this.workAreaPropertiesJPanel = (JPanel { }).jinit_JPanel_0();
        this.itemJPopupMenu.addPopupMenuListener(null /* Java anonymous class of PopupMenuListener: not converted */);
        this.deleteJMenuItem.setText(JR_lit("Delete"));
        this.deleteJMenuItem.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.itemJPopupMenu.add(this.deleteJMenuItem);
        this.copyJMenuItem.setText(JR_lit("Copy"));
        this.copyJMenuItem.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.itemJPopupMenu.add(this.copyJMenuItem);
        this.rotateJMenuItem.setText(JR_lit("Rotate 45*"));
        this.rotateJMenuItem.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.itemJPopupMenu.add(this.rotateJMenuItem);
        this.setLayout((GridLayout { }).jinit_GridLayout_2(1, 1));
        this.workAreaPropertiesJPanel.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.workAreaPropertiesJPanel.setLayout((GridLayout { }).jinit_GridLayout_2(1, 0));
        this.itemJScrollPane1.setViewportView(this.workAreaPropertiesJPanel);
        this.add(this.itemJScrollPane1);
   }
   void rotateJMenuItemMousePressed(MouseEvent evt)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            TreePath treePath;
            treePath = this.workAreaJTree.getSelectionPath();
            this.rotate(treePath, 45);
            this.updateTree();
            this.expand_0();
            this.repaint();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("rotateJMenuItemMousePressed"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void workAreaJTreeMousePressed(MouseEvent evt)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            TreePath * selectedTreePathArray;
            BasicArrayList list;
            selectedTreePathArray = this.workAreaJTree.getSelectionPaths();
            list = this.getNode_1_TreePathA((void *)(selectedTreePathArray));
            if (list.size() > 0) {
                if ((evt.getModifiers() & evt.BUTTON3_MASK) == evt.BUTTON3_MASK) {
                    { int index; for (index = 0; index < JR_len(selectedTreePathArray); index++) {
                        DefaultMutableTreeNode defaultMutableTreeNode;
                        defaultMutableTreeNode = ((DefaultMutableTreeNode)(list.get_(index)));
                        if (JR_isA(defaultMutableTreeNode.getUserObject(), class(CanvasTreeLabel))) {
                            this.itemJPopupMenu.show(this, evt.getX(), evt.getY());
                        } else {
                            this.itemJPopupMenu.show(this, evt.getX(), evt.getY());
                        }
                    } }
                }
                if ((evt.getModifiers() & evt.BUTTON1_MASK) == evt.BUTTON1_MASK) {
                    this.deselectAll();
                    { int index; for (index = 0; index < JR_len(selectedTreePathArray); index++) {
                        DefaultMutableTreeNode defaultMutableTreeNode;
                        defaultMutableTreeNode = ((DefaultMutableTreeNode)(list.get_(index)));
                        if (JR_isA(defaultMutableTreeNode.getUserObject(), class(CanvasTreeLabel))) {
                            MyCanvasEventService_fire((MyCanvasEvent { }).jinit_MyCanvasEvent_1(((JObject)((MyCanvasEventSource { }).jinit_MyCanvasEventSource_2((MyCanvasEventService_jclinit(), MyCanvasEventService_SELECT), defaultMutableTreeNode)))));
                        } else {
                            this.selectGraphicItem(defaultMutableTreeNode);
                        }
                    } }
                }
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("workAreaJTreeMousePressed"), e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   void itemJPopupMenuPopupMenuWillBecomeInvisible(PopupMenuEvent evt)
   {
   }
   void itemJPopupMenuPopupMenuWillBecomeVisible(PopupMenuEvent evt)
   {
   }
   void copyJMenuItemMousePressed(MouseEvent evt)
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            this.copy_0();
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("copyJMenuItemMousePressed"), e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   void deleteJMenuItemMousePressed(MouseEvent evt)
   {
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            TreePath * selectedTreePathArray;
            selectedTreePathArray = this.workAreaJTree.getSelectionPaths();
            { int index; for (index = 0; index < JR_len(selectedTreePathArray); index++) {
                TreePath treePath;
                treePath = selectedTreePathArray[index];
                this.remove(treePath);
                this.updateTree();
                this.expand_0();
                this.repaint();
            } }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("deleteJMenuItemMousePressed"), e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   void workAreaPropertiesJPanelMousePressed(MouseEvent evt)
   {
   }
};


void WorkAreaJTreeJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


