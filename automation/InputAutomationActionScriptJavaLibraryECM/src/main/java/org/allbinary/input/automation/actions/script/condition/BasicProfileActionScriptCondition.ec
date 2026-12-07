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
import "ProfileActionScriptItem"
import "ProfileActionScriptConditionInterface"
import "LogUtil"
import "BasicArrayList"
import "NodeList"
import "Node"
import "GenericProfileActionScriptConditionData"
import "GenericProfileActionScriptInputData"
import "GenericProfileActionScriptOutputData"
import "ProfileActionScriptOutputFactory"
import "ProfileActionScriptInputFactory"
import "ProfileActionScriptConditionFactory"
import "BasicArrayListD"
import "JMenu"
import "JMenuItem"
import "ProfileActionScriptProcessorInterface"
import "ProfileActionScriptNodeInterface"
import "Document"
import "ImageActionScriptOutput"
import "MouseActionScriptInput"
import "KeyboardActionScriptInput"
import "TimeIntervalActionScriptCondition"
import "AlwaysActionScriptCondition"
import "ColorAtActionScriptCondition"
import "JTreeInterfaceFactory"
import "ActionEvent"
import "TreePath"
import "StringMaker"

public class BasicProfileActionScriptCondition : ProfileActionScriptItem
{
public:
   LogUtil logUtil;
   BasicArrayList profileActionProcessorInterfaceVector;
   BasicArrayList profileActionConditionInterfaceVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ProfileActionScriptConditionInterface") || !strcmp(jname, "ProfileActionScriptNodeInterface") || !strcmp(jname, "CustomTreeNodeInterface") || !strcmp(jname, "ProfileActionScriptItemInterface") || !strcmp(jname, "DomNodeInterface") || !strcmp(jname, "MutableTreeNode") || ProfileActionScriptItem::jimplements(jname);
   }

   void jfields_BasicProfileActionScriptCondition()
   {
    this.logUtil = LogUtil_getInstance();
   }
   BasicProfileActionScriptCondition jinit_BasicProfileActionScriptCondition_2(JString label, Node node)
   {
      {
        NodeList nodeList;
        jinit_ProfileActionScriptItem_2(label, node);
        jfields_BasicProfileActionScriptCondition();
        this.init();
        nodeList = node.getChildNodes();
        { int index; for (index = 0; index < nodeList.getLength(); index++) {
            Node actionItemNode;
            actionItemNode = nodeList.item(index);
            if (actionItemNode.getNodeType() == Node_ELEMENT_NODE) {
                
                if (actionItemNode.getNodeName().compareTo((GenericProfileActionScriptConditionData_jclinit(), GenericProfileActionScriptConditionData_NAME)) == 0) {
                    this.addCondition(ProfileActionScriptConditionFactory_getInstance1(actionItemNode));
                } else if (actionItemNode.getNodeName().compareTo((GenericProfileActionScriptInputData_jclinit(), GenericProfileActionScriptInputData_NAME)) == 0) {
                    this.addProcessor(ProfileActionScriptInputFactory_getInstance1(actionItemNode));
                } else if (actionItemNode.getNodeName().compareTo((GenericProfileActionScriptOutputData_jclinit(), GenericProfileActionScriptOutputData_NAME)) == 0) {
                    this.addProcessor(ProfileActionScriptOutputFactory_getInstance1(actionItemNode));
                }
            }
        } }
      }
      return this;
   }
   virtual void addProcessorNodes(Node node)
   {
        NodeList nodeList;
        nodeList = node.getChildNodes();
        { int index; for (index = 0; index < nodeList.getLength(); index++) {
            Node processorActionItemNode;
            processorActionItemNode = nodeList.item(index);
            
            if (processorActionItemNode.getNodeName().compareTo((GenericProfileActionScriptInputData_jclinit(), GenericProfileActionScriptInputData_NAME)) == 0) {
                this.addProcessor(ProfileActionScriptInputFactory_getInstance1(processorActionItemNode));
            } else if (processorActionItemNode.getNodeName().compareTo((GenericProfileActionScriptOutputData_jclinit(), GenericProfileActionScriptOutputData_NAME)) == 0) {
                this.addProcessor(ProfileActionScriptOutputFactory_getInstance1(processorActionItemNode));
            }
        } }
   }
   BasicProfileActionScriptCondition jinit_BasicProfileActionScriptCondition_1(JString label)
   {
      {
        jinit_ProfileActionScriptItem_1(label);
        jfields_BasicProfileActionScriptCondition();
        this.init();
      }
      return this;
   }
   void init()
   {
      JPopupMenu jtemp6;
      JPopupMenu jtemp7;
      JPopupMenu jtemp8;
        this.setProfileActionProcessorInterfaceVector((BasicArrayListD { }).jinit_BasicArrayListD_0());
        this.setProfileActionConditionInterfaceVector((BasicArrayListD { }).jinit_BasicArrayListD_0());
        jtemp6 = this.getJPopupMenu();
        jtemp6.add(this.getConditionJPopupMenu());
        jtemp7 = this.getJPopupMenu();
        jtemp7.add(this.getInputJPopupMenu());
        jtemp8 = this.getJPopupMenu();
        jtemp8.add(this.getOutputJPopupMenu());
   }
   JMenu getConditionJPopupMenu()
   {
        JMenu jMenu;
        JMenuItem jMenuItemColorAt;
        JMenuItem jMenuItemAlways;
        JMenuItem jMenuItemTimeInterval;
        jMenu = (JMenu { }).jinit_JMenu_1((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_NEW_CONDITION));
        jMenuItemColorAt = (JMenuItem { }).jinit_JMenuItem_1((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_NEW_COLOR_AT));
        jMenuItemAlways = (JMenuItem { }).jinit_JMenuItem_1((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_NEW_ALWAYS));
        jMenuItemTimeInterval = (JMenuItem { }).jinit_JMenuItem_1((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_NEW_TIME_INTERVAL));
        jMenuItemColorAt.addActionListener(this);
        jMenuItemAlways.addActionListener(this);
        jMenuItemTimeInterval.addActionListener(this);
        jMenu.add(jMenuItemColorAt);
        jMenu.add(jMenuItemAlways);
        jMenu.add(jMenuItemTimeInterval);
        return jMenu;
   }
   JMenu getInputJPopupMenu()
   {
        JMenu jMenu;
        JMenuItem jMenuItemKey;
        JMenuItem jMenuItemMouse;
        JMenuItem jMenuItemJoystick;
        jMenu = (JMenu { }).jinit_JMenu_1((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_NEW_INPUT));
        jMenuItemKey = (JMenuItem { }).jinit_JMenuItem_1((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_NEW_KEY_INPUT));
        jMenuItemMouse = (JMenuItem { }).jinit_JMenuItem_1((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_NEW_MOUSE_INPUT));
        jMenuItemJoystick = (JMenuItem { }).jinit_JMenuItem_1((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_NEW_JOYSTICK_INPUT));
        jMenuItemKey.addActionListener(this);
        jMenuItemMouse.addActionListener(this);
        jMenuItemJoystick.addActionListener(this);
        jMenu.add(jMenuItemKey);
        jMenu.add(jMenuItemMouse);
        jMenu.add(jMenuItemJoystick);
        return jMenu;
   }
   JMenu getOutputJPopupMenu()
   {
        JMenu jMenu;
        JMenuItem jMenuItemImage;
        jMenu = (JMenu { }).jinit_JMenu_1((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_NEW_OUTPUT));
        jMenuItemImage = (JMenuItem { }).jinit_JMenuItem_1((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_NEW_IMAGE_OUTPUT));
        jMenuItemImage.addActionListener(this);
        jMenu.add(jMenuItemImage);
        return jMenu;
   }
   virtual void addProcessor(JObject profileActionProcessorInterface)
   {
      BasicArrayList jtemp9;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("addInput"));
        jtemp9 = this.getProfileActionProcessorInterfaceVector();
        jtemp9.add(profileActionProcessorInterface);
        this.add(profileActionProcessorInterface);
   }
   virtual void removeProcessor(JObject profileActionProcessorInterface)
   {
      BasicArrayList jtemp10;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("removeInput"));
        jtemp10 = this.getProfileActionProcessorInterfaceVector();
        jtemp10.remove(profileActionProcessorInterface);
        this.remove(profileActionProcessorInterface);
   }
   virtual void removeCondition(JObject profileActionScriptNodeInterface)
   {
      BasicArrayList jtemp11;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("removeCondition"));
        jtemp11 = this.getProfileActionConditionInterfaceVector();
        jtemp11.remove(profileActionScriptNodeInterface);
        this.remove(profileActionScriptNodeInterface);
   }
   virtual void addCondition(JObject profileActionScriptNodeInterface)
   {
      BasicArrayList jtemp12;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("addCondition"));
        jtemp12 = this.getProfileActionConditionInterfaceVector();
        jtemp12.add(profileActionScriptNodeInterface);
        this.add(profileActionScriptNodeInterface);
   }
   virtual Node toXmlNode(Document document)
   {
        Node node;
        BasicArrayList profileActionConditionInterfaceVector;
        int size;
        BasicArrayList profileActionProcessorInterfaceVector;
        int size2;
        node = document.createElement((GenericProfileActionScriptConditionData_jclinit(), GenericProfileActionScriptConditionData_NAME));
        profileActionConditionInterfaceVector = this.getProfileActionConditionInterfaceVector();
        size = profileActionConditionInterfaceVector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject profileActionConditionInterface;
            profileActionConditionInterface = ((JObject)(profileActionConditionInterfaceVector.get_(index)));
            node.appendChild(((Node)((void * (*)(void *, void *))JR_method(profileActionConditionInterface, "toXmlNode"))(profileActionConditionInterface, document)));
        } }
        profileActionProcessorInterfaceVector = this.getProfileActionProcessorInterfaceVector();
        size2 = profileActionProcessorInterfaceVector.size();
        { int index; for (index = 0; index < size2; index++) {
            JObject profileActionProcessorInterface;
            profileActionProcessorInterface = ((JObject)(profileActionProcessorInterfaceVector.get_(index)));
            node.appendChild(((Node)((void * (*)(void *, void *))JR_method(profileActionProcessorInterface, "toXmlNode"))(profileActionProcessorInterface, document)));
        } }
        return node;
   }
   virtual BasicArrayList getProfileActionConditionInterfaceVector()
   {
        return this.profileActionConditionInterfaceVector;
   }
   virtual void setProfileActionConditionInterfaceVector(BasicArrayList profileActionConditionInterfaceVector)
   {
        this.profileActionConditionInterfaceVector = profileActionConditionInterfaceVector;
   }
   virtual void actionPerformed(ActionEvent actionEvent)
   {
      JObject jtemp20;
      JTreeInterfaceFactory jtemp21;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ProfileActionScriptItem::actionPerformed(actionEvent);
            
            if (actionEvent.getActionCommand().compareTo((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_DELETE)) == 0) {
                if (JR_implements(this.getParent(), "ProfileActionScriptNodeInterface")) {
                    JObject profileActionScriptNodeInterface;
                    profileActionScriptNodeInterface = ((JObject)(this.getParent()));
                    ((void (*)(void *, void *))JR_method(profileActionScriptNodeInterface, "removeCondition"))(profileActionScriptNodeInterface, this);
                    jtemp21 = JTreeInterfaceFactory_getInstance();
                    jtemp20 = jtemp21.getJTreeInterface();
                    ((void (*)(void *))JR_method(jtemp20, "updateJTree"))(jtemp20);
                }
            } else if (actionEvent.getActionCommand().compareTo((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_NEW_COLOR_AT)) == 0) {
                this.addCondition((ColorAtActionScriptCondition { }).jinit_ColorAtActionScriptCondition_0());
                this.updateTree();
            } else if (actionEvent.getActionCommand().compareTo((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_NEW_ALWAYS)) == 0) {
                this.addCondition((AlwaysActionScriptCondition { }).jinit_AlwaysActionScriptCondition_0());
                this.updateTree();
            } else if (actionEvent.getActionCommand().compareTo((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_NEW_TIME_INTERVAL)) == 0) {
                this.addCondition((TimeIntervalActionScriptCondition { }).jinit_TimeIntervalActionScriptCondition_0());
                this.updateTree();
            } else if (actionEvent.getActionCommand().compareTo((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_NEW_KEY_INPUT)) == 0) {
                this.addProcessor((KeyboardActionScriptInput { }).jinit_KeyboardActionScriptInput_0());
                this.updateTree();
            } else if (actionEvent.getActionCommand().compareTo((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_NEW_MOUSE_INPUT)) == 0) {
                this.addProcessor((MouseActionScriptInput { }).jinit_MouseActionScriptInput_0());
                this.updateTree();
            } else if (actionEvent.getActionCommand().compareTo((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_NEW_IMAGE_OUTPUT)) == 0) {
                this.addProcessor((ImageActionScriptOutput { }).jinit_ImageActionScriptOutput_0());
                this.updateTree();
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(JR_lit("Error"), this, JR_lit("actionPerformed"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual BasicArrayList getProfileActionProcessorInterfaceVector()
   {
        return this.profileActionProcessorInterfaceVector;
   }
   virtual void setProfileActionProcessorInterfaceVector(BasicArrayList profileActionProcessorInterfaceVector)
   {
        this.profileActionProcessorInterfaceVector = profileActionProcessorInterfaceVector;
   }
   void updateTree()
   {
      JObject jtemp22;
      JTreeInterfaceFactory jtemp23;
      JTree jtemp24;
      JObject jtemp25;
      JTreeInterfaceFactory jtemp26;
        TreePath treePath;
        jtemp23 = JTreeInterfaceFactory_getInstance();
        jtemp22 = jtemp23.getJTreeInterface();
        ((void (*)(void *))JR_method(jtemp22, "updateJTree"))(jtemp22);
        treePath = (TreePath { }).jinit_TreePath_1(this);
        jtemp26 = JTreeInterfaceFactory_getInstance();
        jtemp25 = jtemp26.getJTreeInterface();
        jtemp24 = ((JTree)((void * (*)(void *))JR_method(jtemp25, "getActionScriptJTree"))(jtemp25));
        jtemp24.expandPath(treePath);
   }
   virtual bool shouldProcess(Long frame)
   {
        BasicArrayList profileActionConditionInterfaceVector;
        int size;
        profileActionConditionInterfaceVector = this.getProfileActionConditionInterfaceVector();
        size = profileActionConditionInterfaceVector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject profileActionScriptConditionInterface;
            profileActionScriptConditionInterface = ((JObject)(profileActionConditionInterfaceVector.get_(index)));
            if (!((bool (*)(void *, void *))JR_method(profileActionScriptConditionInterface, "shouldProcess"))(profileActionScriptConditionInterface, frame)) {
                return false;
            }
        } }
        return true;
   }
   virtual void process(Long frame)
   {
      StringMaker jtemp27;
      StringMaker jtemp28;
      StringMaker jtemp29;
      StringMaker jtemp30;
      BasicArrayList jtemp31;
        BasicArrayList profileActionProcessorInterfaceVector;
        int size;
        jtemp31 = this.getProfileActionProcessorInterfaceVector();
        jtemp30 = (StringMaker { }).jinit_StringMaker_0();
        jtemp29 = jtemp30.append(JR_lit("Start - Processing "));
        jtemp28 = jtemp29.appendint(jtemp31.size());
        jtemp27 = jtemp28.append(JR_lit(" inputs"));
        this.logUtil.putF(jtemp27.toString(), this, this.commonStrings.PROCESS);
        profileActionProcessorInterfaceVector = this.getProfileActionProcessorInterfaceVector();
        size = profileActionProcessorInterfaceVector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject profileActionScriptProcessorInterface;
            profileActionScriptProcessorInterface = ((JObject)(profileActionProcessorInterfaceVector.get_(index)));
            ((void (*)(void *, void *))JR_method(profileActionScriptProcessorInterface, "process"))(profileActionScriptProcessorInterface, frame);
        } }
   }
};


void BasicProfileActionScriptCondition_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


