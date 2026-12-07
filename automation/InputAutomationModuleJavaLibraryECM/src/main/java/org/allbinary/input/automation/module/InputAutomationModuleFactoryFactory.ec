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
// package org.allbinary.input.automation.module
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "HashMap"
import "DefaultListModelHelper"
import "HelpSetListener"
import "StdUtil"
import "Collection"
import "Iterator"
import "InputAutomationModuleConfiguration"
import "InputAutomationModuleConfigurations"
import "InputAutomationModuleFactoryInterface"
import "HelpSet"
import "JavaHelpSetNotifier"
import "HelpSetEvent"
import "ListModel"
import "CommonStrings"

public class InputAutomationModuleFactoryFactory : JObject
{
public:
   LogUtil logUtil;
   HashMap hashMap;
   DefaultListModelHelper defaultListModelHelper;
   HelpSetListener helpSetListenerInterface;

   void jfields_InputAutomationModuleFactoryFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   InputAutomationModuleFactoryFactory jinit_InputAutomationModuleFactoryFactory_2(InputAutomationModuleConfigurations inputAutomationModuleConfigurations, HelpSetListener helpSetListenerInterface)
   {
      StdUtil jtemp1;
      HashMap jtemp2;
      ListModel jtemp3;
      jinit_JObject_0();
      jfields_InputAutomationModuleFactoryFactory();
      {
        JObject collection;
        JObject iterator;
        InputAutomationModuleConfiguration inputAutomationModuleConfiguration;
        this.helpSetListenerInterface = helpSetListenerInterface;
        this.defaultListModelHelper = (DefaultListModelHelper { }).jinit_DefaultListModelHelper_0();
        jtemp1 = StdUtil_getInstance();
        this.hashMap = jtemp1.createHashMap();
        jtemp2 = inputAutomationModuleConfigurations.getHashMap();
        collection = jtemp2.values();
        iterator = ((JObject)((void * (*)(void *))JR_method(collection, "iterator"))(collection));
        inputAutomationModuleConfiguration = null;
        while (((bool (*)(void *))JR_method(iterator, "hasNext"))(iterator)) {
            inputAutomationModuleConfiguration = ((InputAutomationModuleConfiguration)(((JObject)((void * (*)(void *))JR_method(iterator, "next"))(iterator))));
            this.add(inputAutomationModuleConfiguration);
        }
        this.defaultListModelHelper.initDefaultModelList();
        jtemp3 = this.defaultListModelHelper.getListModel();
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Loaded ")), JR_ofInt(this.hashMap.size()))), JR_ofString(JR_lit("/")))), JR_ofObject(jtemp3.getSize()))), JR_ofString(JR_lit(" Input Automation Modules"))), this, JR_lit("Contructor"));
      }
      return this;
   }
   void add(InputAutomationModuleConfiguration inputAutomationModuleConfiguration)
   {
        InputAutomationModuleFactoryInterface inputAutomationModuleInterface;
        HelpSet helpSet;
        inputAutomationModuleInterface = inputAutomationModuleConfiguration.getInputAutomationModuleInterface();
        this.hashMap.put(inputAutomationModuleConfiguration.getName(), inputAutomationModuleInterface);
        this.defaultListModelHelper.add(inputAutomationModuleConfiguration.getName());
        helpSet = inputAutomationModuleInterface.getHelpSet();
        if (!JavaHelpSetNotifier_isNotified(helpSet)) {
            HelpSetEvent helpSetEvent;
            helpSetEvent = (HelpSetEvent { }).jinit_HelpSetEvent_3(this, helpSet, HelpSetEvent_HELPSET_ADDED);
            this.helpSetListenerInterface.helpSetAdded(helpSetEvent);
        }
   }
   virtual ListModel getListModel()
   {
        return ((ListModel)(this.defaultListModelHelper.getListModel()));
   }
   virtual InputAutomationModuleFactoryInterface getInstance1(JString moduleName)
   {
        CommonStrings commonStrings;
        InputAutomationModuleFactoryInterface inputAutomationModuleFactoryInterface;
        commonStrings = CommonStrings_getInstance();
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Getting Module: ")), JR_ofString(moduleName)), this, commonStrings.GET_INSTANCE);
        inputAutomationModuleFactoryInterface = ((InputAutomationModuleFactoryInterface)(this.hashMap.get_(moduleName)));
        if (inputAutomationModuleFactoryInterface == null) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Module: ")), JR_ofString(moduleName))), JR_ofString(JR_lit(" was null"))), this, commonStrings.GET_INSTANCE);
        }
        return inputAutomationModuleFactoryInterface;
   }
};


void InputAutomationModuleFactoryFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


