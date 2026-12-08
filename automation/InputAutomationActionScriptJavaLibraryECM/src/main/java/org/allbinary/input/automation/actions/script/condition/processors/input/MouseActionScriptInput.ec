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
import "BasicProfileActionScriptInput"
import "MouseActionScriptInputInterface"
import "LogUtil"
import "Point"
import "MouseActionScriptInputJPanel"
import "DomSearchHelper"
import "MouseActionScriptInputData"
import "Node"
import "NodeList"
import "DomNodeHelper"
import "StdUtil"
import "HashMap"
import "ModDomHelper"
import "Document"
import "MouseInputAutomationProcessor"
import "StringMaker"
import "BooleanFactory"
import "InputEvent"

public class MouseActionScriptInput : BasicProfileActionScriptInput
{
public:
   LogUtil logUtil;
   Point point;
   int buttons;
   MouseActionScriptInputJPanel mouseActionScriptInputJPanel;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MouseActionScriptInputInterface") || !strcmp(jname, "ProfileActionScriptInputInterface") || !strcmp(jname, "ProfileActionScriptProcessorInterface") || !strcmp(jname, "CustomTreeNodeInterface") || !strcmp(jname, "DomNodeInterface") || !strcmp(jname, "MutableTreeNode") || !strcmp(jname, "ProfileActionScriptItemInterface") || BasicProfileActionScriptInput::jimplements(jname);
   }

   void jfields_MouseActionScriptInput()
   {
    this.logUtil = LogUtil_getInstance();
   }
   MouseActionScriptInput jinit_MouseActionScriptInput_1(Node node)
   {
      Integer jtemp3;
      {
        Node actionNode;
        jinit_BasicProfileActionScriptInput_2((MouseActionScriptInput_jclinit(), MouseActionScriptInput_NAME), node);
        jfields_MouseActionScriptInput();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.point = (Point { }).jinit_Point_0();
        actionNode = DomSearchHelper_getNode((MouseActionScriptInputData_jclinit(), MouseActionScriptInputData_NAME), node.getChildNodes());
        if (actionNode != null) {
            NodeList nodeList;
            nodeList = actionNode.getChildNodes();
            { int index; for (index = 0; index < nodeList.getLength(); index++) {
                Node childNode;
                childNode = nodeList.item(index);
                
                if (childNode.getNodeName().compareTo((MouseActionScriptInputData_jclinit(), MouseActionScriptInputData_BUTTONS)) == 0) {
                    JString buttons;
                    buttons = DomNodeHelper_getTextNodeValue_1(childNode);
                    jtemp3 = Integer_valueOfString(buttons);
                    this.setButtonClicks(jtemp3.intValue());
                } else if (childNode.getNodeName().compareTo((MouseActionScriptInputData_jclinit(), MouseActionScriptInputData_MOVE)) == 0) {
                    Node mouseXNode;
                    JString mouseXString;
                    Integer mouseXInteger;
                    Node mouseYNode;
                    JString mouseYString;
                    Integer mouseYInteger;
                    Point newPoint;
                    mouseXNode = DomSearchHelper_getNode((MouseActionScriptInputData_jclinit(), MouseActionScriptInputData_MOVE_X), childNode.getChildNodes());
                    mouseXString = DomNodeHelper_getTextNodeValue_1(mouseXNode);
                    mouseXInteger = Integer_valueOfString(mouseXString);
                    mouseYNode = DomSearchHelper_getNode((MouseActionScriptInputData_jclinit(), MouseActionScriptInputData_MOVE_Y), childNode.getChildNodes());
                    mouseYString = DomNodeHelper_getTextNodeValue_1(mouseYNode);
                    mouseYInteger = Integer_valueOfString(mouseYString);
                    newPoint = (Point { }).jinit_Point_2(mouseXInteger.intValue(), mouseYInteger.intValue());
                    this.setPoint(newPoint);
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("Action Script Input Unknown Node")));
                }
            } }
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Action Script Input Node Null")));
        }
        this.setAllowsChildren(false);
        this.mouseActionScriptInputJPanel = (MouseActionScriptInputJPanel { }).jinit_MouseActionScriptInputJPanel_1(this);
      }
      return this;
   }
   MouseActionScriptInput jinit_MouseActionScriptInput_0()
   {
      {
        jinit_BasicProfileActionScriptInput_1((MouseActionScriptInput_jclinit(), MouseActionScriptInput_NAME));
        jfields_MouseActionScriptInput();
        this.point = (Point { }).jinit_Point_0();
        this.setAllowsChildren(false);
        this.mouseActionScriptInputJPanel = (MouseActionScriptInputJPanel { }).jinit_MouseActionScriptInputJPanel_1(this);
      }
      return this;
   }
   virtual void setPoint(Point point)
   {
        this.point = point;
   }
   virtual Point getPoint()
   {
        return this.point;
   }
   virtual int getButtonClicks()
   {
        return this.buttons;
   }
   virtual void setButtonClicks(int buttons)
   {
        this.buttons = buttons;
   }
   virtual void showDialog()
   {
      JDialog jtemp4;
        jtemp4 = this.mouseActionScriptInputJPanel.getMouseActionJDialog();
        jtemp4.setVisible(true);
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp5;
        HashMap hashMap;
        jtemp5 = StdUtil_getInstance();
        hashMap = jtemp5.createHashMap();
        hashMap.put((MouseActionScriptInputData_jclinit(), MouseActionScriptInputData_BUTTONS), JR_ofInt(this.getButtonClicks()));
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("HashMap: ")), JR_ofString(hashMap.toString())), this, JR_lit("toHashMap()"));
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
      StdUtil jtemp6;
      Point jtemp7;
      Point jtemp8;
        Node node;
        Node mouseNode;
        HashMap hashMap;
        node = BasicProfileActionScriptInput::toXmlNode(document);
        mouseNode = ModDomHelper_createNodeWithValueNodes_3_DocumentStringHashMap(document, (MouseActionScriptInputData_jclinit(), MouseActionScriptInputData_NAME), this.toHashMap());
        node.appendChild(mouseNode);
        jtemp6 = StdUtil_getInstance();
        hashMap = jtemp6.createHashMap();
        jtemp7 = this.getPoint();
        hashMap.put((MouseActionScriptInputData_jclinit(), MouseActionScriptInputData_MOVE_X), JR_ofInt(jtemp7.x));
        jtemp8 = this.getPoint();
        hashMap.put((MouseActionScriptInputData_jclinit(), MouseActionScriptInputData_MOVE_Y), JR_ofInt(jtemp8.y));
        mouseNode.appendChild(ModDomHelper_createNodeWithValueNodes_3_DocumentStringHashMap(document, (MouseActionScriptInputData_jclinit(), MouseActionScriptInputData_MOVE), hashMap));
        return node;
   }
   virtual void process(Long frame)
   {
        MouseInputAutomationProcessor_process(this);
   }
   virtual void log()
   {
      JObject jtemp9;
        StringMaker buttonStringBuffer;
        BooleanFactory booleanFactory;
        buttonStringBuffer = (StringMaker { }).jinit_StringMaker_0();
        buttonStringBuffer.append(JR_lit("1: "));
        booleanFactory = BooleanFactory_getInstance();
        if ((this.getButtonClicks() & InputEvent_BUTTON1_MASK) != 0) {
            buttonStringBuffer.append(booleanFactory.TRUE_STRING);
        } else {
            buttonStringBuffer.append(booleanFactory.FALSE_STRING);
        }
        buttonStringBuffer.append(JR_lit(" 2: "));
        if ((this.getButtonClicks() & InputEvent_BUTTON2_MASK) != 0) {
            buttonStringBuffer.append(booleanFactory.TRUE_STRING);
        } else {
            buttonStringBuffer.append(booleanFactory.FALSE_STRING);
        }
        buttonStringBuffer.append(JR_lit(" 3: "));
        if ((this.getButtonClicks() & InputEvent_BUTTON3_MASK) != 0) {
            buttonStringBuffer.append(booleanFactory.TRUE_STRING);
        } else {
            buttonStringBuffer.append(booleanFactory.FALSE_STRING);
        }
        jtemp9 = this.getInputRobotInterface();
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Input Type: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(jtemp9, "getName"))(jtemp9))))), JR_ofString(JR_lit(" Point: ")))), JR_ofObject(this.getPoint()))), JR_ofString(JR_lit(" Buttons Clicked: ")))), JR_ofString(buttonStringBuffer.toString())), this, JR_lit("log"));
   }
};

JString MouseActionScriptInput_NAME;

void MouseActionScriptInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MouseActionScriptInput_NAME = JR_lit("Mouse");
}


