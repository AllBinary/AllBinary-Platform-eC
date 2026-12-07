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
import "TimeIntervalActionScriptConditionInterface"
import "LogUtil"
import "TimeIntervalActionScriptConditionJPanel"
import "TimeDelayHelper"
import "DomSearchHelper"
import "TimeIntervalActionScriptConditionData"
import "Node"
import "NodeList"
import "DomNodeHelper"
import "StdUtil"
import "HashMap"
import "ModDomHelper"
import "Document"

public class TimeIntervalActionScriptCondition : BasicProfileActionScriptCondition
{
public:
   LogUtil logUtil;
   TimeIntervalActionScriptConditionJPanel timeIntervalActionScriptConditionJPanel;
   TimeDelayHelper timeHelper;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TimeIntervalActionScriptConditionInterface") || BasicProfileActionScriptCondition::jimplements(jname);
   }

   void jfields_TimeIntervalActionScriptCondition()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TimeIntervalActionScriptCondition jinit_TimeIntervalActionScriptCondition_1(Node node)
   {
      {
        Node actionNode;
        jinit_BasicProfileActionScriptCondition_2((TimeIntervalActionScriptCondition_jclinit(), TimeIntervalActionScriptCondition_NAME), node);
        jfields_TimeIntervalActionScriptCondition();
        actionNode = DomSearchHelper_getNode((TimeIntervalActionScriptConditionData_jclinit(), TimeIntervalActionScriptConditionData_NAME), node.getChildNodes());
        if (actionNode != null) {
            NodeList nodeList;
            nodeList = actionNode.getChildNodes();
            { int index; for (index = 0; index < nodeList.getLength(); index++) {
                Node childNode;
                childNode = nodeList.item(index);
                
                if (childNode.getNodeName().compareTo((TimeIntervalActionScriptConditionData_jclinit(), TimeIntervalActionScriptConditionData_TIME)) == 0) {
                    JString interval;
                    interval = DomNodeHelper_getTextNodeValue_1(childNode);
                    this.setTimeDelayHelper((TimeDelayHelper { }).jinit_TimeDelayHelper_1(Integer_valueOfString(interval)));
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("Time Interval Action Script Condition Unknown Node")));
                }
            } }
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Time Interval Action Script Condition Node Null")));
        }
        this.init();
      }
      return this;
   }
   TimeIntervalActionScriptCondition jinit_TimeIntervalActionScriptCondition_0()
   {
      {
        jinit_BasicProfileActionScriptCondition_1((TimeIntervalActionScriptCondition_jclinit(), TimeIntervalActionScriptCondition_NAME));
        jfields_TimeIntervalActionScriptCondition();
        this.setTimeDelayHelper((TimeDelayHelper { }).jinit_TimeDelayHelper_1(0));
        this.init();
      }
      return this;
   }
   void init()
   {
        this.timeIntervalActionScriptConditionJPanel = (TimeIntervalActionScriptConditionJPanel { }).jinit_TimeIntervalActionScriptConditionJPanel_1(this);
   }
   virtual void showDialog()
   {
      JDialog jtemp2;
        jtemp2 = this.timeIntervalActionScriptConditionJPanel.getTimeIntervalActionJDialog();
        jtemp2.setVisible(true);
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp3;
        HashMap hashMap;
        jtemp3 = StdUtil_getInstance();
        hashMap = jtemp3.createHashMap();
        hashMap.put((TimeIntervalActionScriptConditionData_jclinit(), TimeIntervalActionScriptConditionData_TIME), JR_ofInt(this.timeHelper.delay));
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("HashMap: ")), JR_ofString(hashMap.toString())), this, JR_lit("toHashMap()"));
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
        Node node;
        node = BasicProfileActionScriptCondition::toXmlNode(document);
        node.appendChild(ModDomHelper_createNodeWithValueNodes_3_DocumentStringHashMap(document, (TimeIntervalActionScriptConditionData_jclinit(), TimeIntervalActionScriptConditionData_NAME), this.toHashMap()));
        return node;
   }
   virtual void log()
   {
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Time Interval: ")), JR_ofInt(this.timeHelper.delay)), this, JR_lit("log"));
   }
   virtual TimeDelayHelper getTimeDelayHelper()
   {
        return this.timeHelper;
   }
   virtual void setTimeDelayHelper(TimeDelayHelper timeHelper)
   {
        this.timeHelper = timeHelper;
   }
   virtual bool shouldProcess(Long frame)
   {
        TimeDelayHelper timeHelper;
        timeHelper = this.getTimeDelayHelper();
        if (timeHelper.isTimeTNT()) {
            timeHelper.setStartTimeTNT();
            return BasicProfileActionScriptCondition::shouldProcess(frame);
        }
        return false;
   }
};

JString TimeIntervalActionScriptCondition_NAME;

void TimeIntervalActionScriptCondition_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TimeIntervalActionScriptCondition_NAME = JR_lit("Time Interval");
}


