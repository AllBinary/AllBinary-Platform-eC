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
import "KeyboardActionScriptInputInterface"
import "LogUtil"
import "KeySingletonFactory"
import "KeyEvent"
import "KeyboardActionScriptInputJPanel"
import "DomSearchHelper"
import "KeyboardActionScriptInputData"
import "Node"
import "NodeList"
import "BasicArrayListD"
import "BasicArrayList"
import "DomNodeHelper"
import "CommonLabels"
import "StringMaker"
import "KeyUtil"
import "StdUtil"
import "HashMap"
import "ModDomHelper"
import "Document"
import "KeyboardInputAutomationProcessor"

public class KeyboardActionScriptInput : BasicProfileActionScriptInput
{
public:
   LogUtil logUtil;
   Integer * keyArray;
   KeyboardActionScriptInputJPanel keyboardActionScriptInputJPanel;
   bool press;
   bool release;
   int delayBetweenKeys;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "KeyboardActionScriptInputInterface") || !strcmp(jname, "ProfileActionScriptInputInterface") || !strcmp(jname, "ProfileActionScriptProcessorInterface") || !strcmp(jname, "CustomTreeNodeInterface") || !strcmp(jname, "DomNodeInterface") || !strcmp(jname, "MutableTreeNode") || !strcmp(jname, "ProfileActionScriptItemInterface") || BasicProfileActionScriptInput::jimplements(jname);
   }

   void jfields_KeyboardActionScriptInput()
   {
    this.logUtil = LogUtil_getInstance();
    this.keyArray = ((Integer *) JR_arrayOfRef(1, KeySingletonFactory_getInstance1(KeyEvent_VK_0)));
   }
   KeyboardActionScriptInput jinit_KeyboardActionScriptInput_1(Node node)
   {
      Integer jtemp5;
      {
        Node actionNode;
        jinit_BasicProfileActionScriptInput_2((KeyboardActionScriptInput_jclinit(), KeyboardActionScriptInput_NAME), node);
        jfields_KeyboardActionScriptInput();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        actionNode = DomSearchHelper_getNode((KeyboardActionScriptInputData_jclinit(), KeyboardActionScriptInputData_NAME), node.getChildNodes());
        if (actionNode != null) {
            NodeList nodeList;
            BasicArrayList vector;
            nodeList = actionNode.getChildNodes();
            vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            { int index; for (index = 0; index < nodeList.getLength(); index++) {
                Node childNode;
                childNode = nodeList.item(index);
                
                if (childNode.getNodeName().startsWith((KeyboardActionScriptInputData_jclinit(), KeyboardActionScriptInputData_KEY))) {
                    JString keyString;
                    keyString = DomNodeHelper_getTextNodeValue_1(childNode);
                    vector.add(Integer_valueOfString(keyString));
                } else if (childNode.getNodeName().compareTo((KeyboardActionScriptInputData_jclinit(), KeyboardActionScriptInputData_DELAY_BETWEEN_KEYS)) == 0) {
                    JString time;
                    time = DomNodeHelper_getTextNodeValue_1(childNode);
                    jtemp5 = Integer_valueOfString(time);
                    this.setDelayBetweenKeys(jtemp5.intValue());
                } else if (childNode.getNodeName().compareTo((KeyboardActionScriptInputData_jclinit(), KeyboardActionScriptInputData_PRESS)) == 0) {
                    JString value;
                    value = DomNodeHelper_getTextNodeValue_1(childNode);
                    this.setPress(Boolean_valueOfString(value));
                } else if (childNode.getNodeName().compareTo((KeyboardActionScriptInputData_jclinit(), KeyboardActionScriptInputData_RELEASE)) == 0) {
                    JString value;
                    value = DomNodeHelper_getTextNodeValue_1(childNode);
                    this.setRelease(Boolean_valueOfString(value));
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("Action Script Input Unknown Node")));
                }
            } }
            this.setKeyArray((void *)(((Integer *)(vector.toArrayType((void *)(((Integer *) JR_newArray(sizeof(Integer), vector.size()))))))));
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Action Script Input Node Null")));
        }
        this.setAllowsChildren(false);
        if (!this.isPress() && !this.isRelease()) {
            this.setNormal();
        }
        this.keyboardActionScriptInputJPanel = (KeyboardActionScriptInputJPanel { }).jinit_KeyboardActionScriptInputJPanel_1(this);
      }
      return this;
   }
   KeyboardActionScriptInput jinit_KeyboardActionScriptInput_0()
   {
      {
        jinit_BasicProfileActionScriptInput_1((KeyboardActionScriptInput_jclinit(), KeyboardActionScriptInput_NAME));
        jfields_KeyboardActionScriptInput();
        if (!this.isPress() && !this.isRelease()) {
            this.setNormal();
        }
        this.setAllowsChildren(false);
        this.setTime(120);
        this.keyboardActionScriptInputJPanel = (KeyboardActionScriptInputJPanel { }).jinit_KeyboardActionScriptInputJPanel_1(this);
      }
      return this;
   }
   virtual int getDelayBetweenKeys()
   {
        return this.delayBetweenKeys;
   }
   virtual void setDelayBetweenKeys(int delayBetweenKeys)
   {
        this.delayBetweenKeys = delayBetweenKeys;
   }
   virtual bool isPress()
   {
        return this.press;
   }
   virtual void setPress(bool press)
   {
        this.press = press;
   }
   virtual bool isRelease()
   {
        return this.release;
   }
   virtual void setRelease(bool release)
   {
        this.release = release;
   }
   virtual bool isNormal()
   {
        return this.isRelease() && this.isPress();
   }
   virtual void setNormal()
   {
        this.setPress(true);
        this.setRelease(true);
   }
   virtual Integer * getKeyArray()
   {
        return this.keyArray;
   }
   virtual void setKeyArray(Integer * keyArray)
   {
      CommonLabels jtemp6;
        if (keyArray != null) {
            jtemp6 = CommonLabels_getInstance();
        this.logUtil.putF(JR_concat(JR_ofString(jtemp6.START), JR_ofInt(JR_len(keyArray))), this, JR_lit("setKeyArray"));
        }
        this.keyArray = keyArray;
   }
   virtual void showDialog()
   {
      JDialog jtemp7;
        jtemp7 = this.keyboardActionScriptInputJPanel.getKeyActionJDialog();
        jtemp7.setVisible(true);
   }
   virtual JString getText()
   {
        return KeyboardActionScriptInput_getText_1((void *)(this.getKeyArray()));
   }
   virtual void setText(JString text)
   {
      CommonLabels jtemp8;
        Integer * integerArray;
        jtemp8 = CommonLabels_getInstance();
        this.logUtil.putF(JR_concat(JR_ofString(jtemp8.START), JR_ofString(text)), this, JR_lit("setText"));
        integerArray = this.integerArrayValue(text);
        this.setKeyArray((void *)(integerArray));
   }
   Integer * integerArrayValue(JString text)
   {
      CommonLabels jtemp9;
      CommonLabels jtemp10;
      ABHashtable jtemp11;
        BasicArrayList vector;
        int index;
        Integer * integerArray;
        jtemp9 = CommonLabels_getInstance();
        this.logUtil.putF(JR_concat(JR_ofString(jtemp9.START), JR_ofString(text)), this, JR_lit("integerArrayValue"));
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        index = 0;
        while (index < text.length()) {
            uint16 aChar;
            aChar = text.charAt(index);
            if (aChar == ((uint16) '&')) {
                if (text.charAt(index + 1) == ((uint16) '#')) {
                    int endIndex;
                    endIndex = text.indexOfChar_2(((uint16) ';'), index + 1);
                    if (endIndex != -1) {
                        JString nextCharString;
                        nextCharString = text.substring_2(index + 2, endIndex);
                        jtemp10 = CommonLabels_getInstance();
                        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(jtemp10.NEXT), JR_ofString(JR_lit(" Char String: ")))), JR_ofString(nextCharString)), this, JR_lit("integerArrayValue"));
                        vector.add(Integer_valueOfString(nextCharString.substring_2(index, nextCharString.length())));
                        index = index + nextCharString.length() + 3;
                        continue;
                    }
                }
            }
            jtemp11 = KeySingletonFactory_getHashtable();
            vector.add(jtemp11.get_(JR_ofChar(aChar)));
            index++;
        }
        integerArray = ((Integer *)(vector.toArrayType((void *)(((Integer *) JR_newArray(sizeof(Integer), vector.size()))))));
        return integerArray;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp12;
        HashMap hashMap;
        jtemp12 = StdUtil_getInstance();
        hashMap = jtemp12.createHashMap();
        
        { int index; for (index = 0; index < JR_len(this.getKeyArray()); index++) {
            hashMap.put(JR_concat(JR_ofString((KeyboardActionScriptInputData_jclinit(), KeyboardActionScriptInputData_KEY)), JR_ofInt(index)), JR_ofObject(this.getKeyArray()[index]));
        } }
        hashMap.put((KeyboardActionScriptInputData_jclinit(), KeyboardActionScriptInputData_DELAY_BETWEEN_KEYS), JR_ofInt(this.getDelayBetweenKeys()));
        hashMap.put((KeyboardActionScriptInputData_jclinit(), KeyboardActionScriptInputData_PRESS), JR_ofBool(this.isPress()));
        hashMap.put((KeyboardActionScriptInputData_jclinit(), KeyboardActionScriptInputData_RELEASE), JR_ofBool(this.isRelease()));
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("HashMap: ")), JR_ofString(hashMap.toString())), this, JR_lit("toHashMap()"));
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
        Node node;
        node = BasicProfileActionScriptInput::toXmlNode(document);
        node.appendChild(ModDomHelper_createNodeWithValueNodes_3_DocumentStringHashMap(document, (KeyboardActionScriptInputData_jclinit(), KeyboardActionScriptInputData_NAME), this.toHashMap()));
        return node;
   }
   virtual void process(Long frame)
   {
        KeyboardInputAutomationProcessor_process(this);
   }
   virtual void log()
   {
        this.logUtil.putF(this.toString(), this, JR_lit("log"));
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(BasicProfileActionScriptInput::toString());
        stringBuffer.append(JR_lit(" Text: "));
        stringBuffer.append(this.getText());
        stringBuffer.append(JR_lit(" isPress: "));
        stringBuffer.appendboolean(this.isPress());
        stringBuffer.append(JR_lit(" isRelease: "));
        stringBuffer.appendboolean(this.isRelease());
        stringBuffer.append(JR_lit(" Between Key Delay: "));
        stringBuffer.appendint(this.getDelayBetweenKeys());
        return stringBuffer.toString();
   }
};

JString KeyboardActionScriptInput_NAME;

void KeyboardActionScriptInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   KeyboardActionScriptInput_NAME = JR_lit("Keyboard");
}

JString KeyboardActionScriptInput_getText_1(Integer * integerArray)
{
        int index;
        StringMaker stringBuffer;
        index = 0;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        while (index < JR_len(integerArray)) {
            Integer nextInteger;
            nextInteger = integerArray[index];
            if (KeyUtil_isNormallyDisplayed(nextInteger)) {
                stringBuffer.append(KeyEvent_getKeyText(nextInteger));
            } else {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("&#")), JR_ofObject(nextInteger))), JR_ofString(JR_lit(";"))));
            }
            index++;
        }
        return stringBuffer.toString();
}


