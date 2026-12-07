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
import "BasicProfileActionScriptCondition"
import "ColorAtActionScriptConditionInterface"
import "LogUtil"
import "ColorAtActionScriptConditionJPanel"
import "Point"
import "ColorRange"
import "ColorRangeInterface"
import "DomSearchHelper"
import "ColorAtActionScriptConditionData"
import "Node"
import "NodeList"
import "DomNodeHelper"
import "StdUtil"
import "HashMap"
import "ModDomHelper"
import "Document"
import "CapturedBufferedImagesCacheSingleton"
import "AutomaticCacheInterface"
import "BufferedImageFrameCacheable"
import "BufferedImage"
import "ColorCacheFactory"
import "ColorCacheable"
import "Color"
import "StringMaker"
import "CommonSeps"

public class ColorAtActionScriptCondition : BasicProfileActionScriptCondition
{
public:
   LogUtil logUtil;
   ColorAtActionScriptConditionJPanel colorAtActionScriptConditionJPanel;
   Point point;
   JObject colorRangeInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ColorAtActionScriptConditionInterface") || BasicProfileActionScriptCondition::jimplements(jname);
   }

   void jfields_ColorAtActionScriptCondition()
   {
    this.logUtil = LogUtil_getInstance();
    this.colorRangeInterface = ((JObject)((ColorRange { }).jinit_ColorRange_0()));
   }
   ColorAtActionScriptCondition jinit_ColorAtActionScriptCondition_1(Node node)
   {
      JObject jtemp9;
      JObject jtemp10;
      JObject jtemp11;
      JObject jtemp12;
      JObject jtemp13;
      JObject jtemp14;
      {
        Node actionNode;
        jinit_BasicProfileActionScriptCondition_2((ColorAtActionScriptCondition_jclinit(), ColorAtActionScriptCondition_NAME), node);
        jfields_ColorAtActionScriptCondition();
        this.point = (Point { }).jinit_Point_2(0, 0);
        actionNode = DomSearchHelper_getNode((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_NAME), node.getChildNodes());
        if (actionNode != null) {
            NodeList nodeList;
            nodeList = actionNode.getChildNodes();
            { int index; for (index = 0; index < nodeList.getLength(); index++) {
                Node childNode;
                childNode = nodeList.item(index);
                
                if (childNode.getNodeName().compareTo((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_LOCATION_X)) == 0) {
                    JString locationX;
                    locationX = DomNodeHelper_getTextNodeValue_1(childNode);
                    this.point.x = Integer_valueOfString(locationX);
                } else if (childNode.getNodeName().compareTo((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_LOCATION_Y)) == 0) {
                    JString locationY;
                    locationY = DomNodeHelper_getTextNodeValue_1(childNode);
                    this.point.y = Integer_valueOfString(locationY);
                } else if (childNode.getNodeName().compareTo((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_MIN_RED)) == 0) {
                    JString string;
                    string = DomNodeHelper_getTextNodeValue_1(childNode);
                    jtemp14 = this.getColorRangeInterface();
                    ((void (*)(void *, int))JR_method(jtemp14, "setMinRed"))(jtemp14, Integer_valueOfString(string));
                } else if (childNode.getNodeName().compareTo((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_MAX_RED)) == 0) {
                    JString string;
                    string = DomNodeHelper_getTextNodeValue_1(childNode);
                    jtemp13 = this.getColorRangeInterface();
                    ((void (*)(void *, int))JR_method(jtemp13, "setMaxRed"))(jtemp13, Integer_valueOfString(string));
                } else if (childNode.getNodeName().compareTo((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_MIN_GREEN)) == 0) {
                    JString string;
                    string = DomNodeHelper_getTextNodeValue_1(childNode);
                    jtemp12 = this.getColorRangeInterface();
                    ((void (*)(void *, int))JR_method(jtemp12, "setMinGreen"))(jtemp12, Integer_valueOfString(string));
                } else if (childNode.getNodeName().compareTo((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_MAX_GREEN)) == 0) {
                    JString string;
                    string = DomNodeHelper_getTextNodeValue_1(childNode);
                    jtemp11 = this.getColorRangeInterface();
                    ((void (*)(void *, int))JR_method(jtemp11, "setMaxGreen"))(jtemp11, Integer_valueOfString(string));
                } else if (childNode.getNodeName().compareTo((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_MIN_BLUE)) == 0) {
                    JString string;
                    string = DomNodeHelper_getTextNodeValue_1(childNode);
                    jtemp10 = this.getColorRangeInterface();
                    ((void (*)(void *, int))JR_method(jtemp10, "setMinBlue"))(jtemp10, Integer_valueOfString(string));
                } else if (childNode.getNodeName().compareTo((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_MAX_BLUE)) == 0) {
                    JString string;
                    string = DomNodeHelper_getTextNodeValue_1(childNode);
                    jtemp9 = this.getColorRangeInterface();
                    ((void (*)(void *, int))JR_method(jtemp9, "setMaxBlue"))(jtemp9, Integer_valueOfString(string));
                }
            } }
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Color At Action Script Condition Node Null")));
        }
        this.init();
      }
      return this;
   }
   ColorAtActionScriptCondition jinit_ColorAtActionScriptCondition_0()
   {
      {
        jinit_BasicProfileActionScriptCondition_1((ColorAtActionScriptCondition_jclinit(), ColorAtActionScriptCondition_NAME));
        jfields_ColorAtActionScriptCondition();
        this.point = (Point { }).jinit_Point_2(0, 0);
        this.init();
      }
      return this;
   }
   void init()
   {
        this.colorAtActionScriptConditionJPanel = (ColorAtActionScriptConditionJPanel { }).jinit_ColorAtActionScriptConditionJPanel_1(this);
   }
   virtual Point getPoint()
   {
        return this.point;
   }
   virtual void setPoint(Point point)
   {
        this.point = point;
   }
   virtual void showDialog()
   {
      JDialog jtemp15;
        jtemp15 = this.colorAtActionScriptConditionJPanel.getColorAtActionJDialog();
        jtemp15.setVisible(true);
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp16;
      Point jtemp17;
      Point jtemp18;
      JObject jtemp19;
      JObject jtemp20;
      JObject jtemp21;
      JObject jtemp22;
      JObject jtemp23;
      JObject jtemp24;
        HashMap hashMap;
        jtemp16 = StdUtil_getInstance();
        hashMap = jtemp16.createHashMap();
        jtemp17 = this.getPoint();
        hashMap.put((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_LOCATION_X), JR_ofInt(jtemp17.x));
        jtemp18 = this.getPoint();
        hashMap.put((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_LOCATION_Y), JR_ofInt(jtemp18.y));
        jtemp19 = this.getColorRangeInterface();
        hashMap.put((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_MIN_RED), JR_ofInt(((int (*)(void *))JR_method(jtemp19, "getMinRed"))(jtemp19)));
        jtemp20 = this.getColorRangeInterface();
        hashMap.put((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_MAX_RED), JR_ofInt(((int (*)(void *))JR_method(jtemp20, "getMaxRed"))(jtemp20)));
        jtemp21 = this.getColorRangeInterface();
        hashMap.put((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_MIN_GREEN), JR_ofInt(((int (*)(void *))JR_method(jtemp21, "getMinGreen"))(jtemp21)));
        jtemp22 = this.getColorRangeInterface();
        hashMap.put((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_MAX_GREEN), JR_ofInt(((int (*)(void *))JR_method(jtemp22, "getMaxGreen"))(jtemp22)));
        jtemp23 = this.getColorRangeInterface();
        hashMap.put((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_MIN_BLUE), JR_ofInt(((int (*)(void *))JR_method(jtemp23, "getMinBlue"))(jtemp23)));
        jtemp24 = this.getColorRangeInterface();
        hashMap.put((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_MAX_BLUE), JR_ofInt(((int (*)(void *))JR_method(jtemp24, "getMaxBlue"))(jtemp24)));
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("HashMap: ")), JR_ofString(hashMap.toString())), this, JR_lit("toHashMap()"));
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
        Node node;
        node = BasicProfileActionScriptCondition::toXmlNode(document);
        node.appendChild(ModDomHelper_createNodeWithValueNodes_3_DocumentStringHashMap(document, (ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_NAME), this.toHashMap()));
        return node;
   }
   virtual bool shouldProcess(int64 frame)
   {
      Point jtemp25;
      Point jtemp26;
        BufferedImageFrameCacheable capturedBufferedImageCacheable;
        BufferedImage bufferedImage;
        JObject automaticCacheInterface;
        Integer colorInteger;
        ColorCacheable colorCacheable;
        Color color;
        capturedBufferedImageCacheable = ((BufferedImageFrameCacheable)(((JObject)((void * (*)(void *, void *))JR_method((((JObject)(CapturedBufferedImagesCacheSingleton_getInstance()))), "get_"))((((JObject)(CapturedBufferedImagesCacheSingleton_getInstance()))), Long_valueOf(frame)))));
        bufferedImage = capturedBufferedImageCacheable.getBufferedImage();
        automaticCacheInterface = ColorCacheFactory_getInstance();
        jtemp25 = this.getPoint();
        jtemp26 = this.getPoint();
        colorInteger = Integer_valueOf(bufferedImage.getRGB(jtemp25.x, jtemp26.y));
        colorCacheable = ((ColorCacheable)(((JObject)((void * (*)(void *, void *))JR_method(automaticCacheInterface, "get_"))(automaticCacheInterface, colorInteger))));
        color = colorCacheable.getColor();
        if (((bool (*)(void *, void *))JR_method(this.colorRangeInterface, "isInRange"))(this.colorRangeInterface, color)) {
            return BasicProfileActionScriptCondition::shouldProcess(frame);
        }
        return false;
   }
   virtual void log()
   {
      StringMaker jtemp27;
      StringMaker jtemp28;
      StringMaker jtemp29;
      StringMaker jtemp30;
      StringMaker jtemp31;
      Point jtemp32;
      CommonSeps jtemp33;
      JObject jtemp34;
        JString message;
        jtemp32 = this.getPoint();
        jtemp31 = (StringMaker { }).jinit_StringMaker_0();
        jtemp33 = CommonSeps_getInstance();
        jtemp30 = jtemp31.append(JR_lit("getPoint(): "));
        jtemp34 = this.getColorRangeInterface();
        jtemp29 = jtemp30.append(jtemp32.toString());
        jtemp28 = jtemp29.append(jtemp33.NEW_LINE);
        jtemp27 = jtemp28.append(((JString)((void * (*)(void *))JR_method(jtemp34, "toString"))(jtemp34)));
        message = jtemp27.toString();
        this.logUtil.putF(message, this, JR_lit("log"));
   }
   virtual JObject getColorRangeInterface()
   {
        return this.colorRangeInterface;
   }
   virtual void setColorRangeInterface(JObject colorRangeInterface)
   {
        this.colorRangeInterface = colorRangeInterface;
   }
};

JString ColorAtActionScriptCondition_NAME;

void ColorAtActionScriptCondition_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ColorAtActionScriptCondition_NAME = JR_lit("If Color At");
}


