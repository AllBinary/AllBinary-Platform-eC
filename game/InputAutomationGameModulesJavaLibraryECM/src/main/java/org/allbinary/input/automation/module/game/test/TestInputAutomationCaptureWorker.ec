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
// package org.allbinary.input.automation.module.game.test
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbstractInputAutomationWorker"
import "LogUtil"
import "GenericProfileActions"
import "InputAutomationActionInterface"
import "ImageComparatorConstraintsInterface"
import "MotionRectangleConstraintsInterface"
import "CapturedBufferedImagesCacheSingleton"
import "J2SECacheInterface"
import "HashMap"
import "Set"
import "GenericProfileAction"
import "GenericProfileActionScript"
import "BasicArrayList"

public class TestInputAutomationCaptureWorker : AbstractInputAutomationWorker
{
public:
   LogUtil logUtil;
   GenericProfileActions genericProfileActions;
   JString MESSAGE;
   JString PROCESS_DATA_WORKER_RESULTS;
   JString IMAGE_AVAILABLE_SO_PROCESSING;
   JString IMAGE_NOT_AVAILABLE;

   void jfields_TestInputAutomationCaptureWorker()
   {
    this.logUtil = LogUtil_getInstance();
    this.MESSAGE = JR_lit("GenericInputAutomationCaptureWorker");
    this.PROCESS_DATA_WORKER_RESULTS = JR_lit("processDataWorkerResults");
    this.IMAGE_AVAILABLE_SO_PROCESSING = JR_lit("Image Available so processing");
    this.IMAGE_NOT_AVAILABLE = JR_lit("Image Not Available");
   }
   TestInputAutomationCaptureWorker jinit_TestInputAutomationCaptureWorker_4(JObject inputAutomationActionInterface, GenericProfileActions genericProfileActions, JObject imageComparatorConstraintsInterface, JObject motionRectangleConstraintsInterface)
   {
      {
        jinit_AbstractInputAutomationWorker_1(inputAutomationActionInterface);
        jfields_TestInputAutomationCaptureWorker();
        this.logUtil.putF(this.MESSAGE, this, this.commonStrings.CONSTRUCTOR);
        this.setGenericProfileActions(genericProfileActions);
      }
      return this;
   }
   virtual void processDataWorkerResults()
   {
      GenericProfileActions jtemp3;
        JObject cacheInterface;
        cacheInterface = ((JObject)(CapturedBufferedImagesCacheSingleton_getInstance()));
        
        if (((int (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(cacheInterface, "keySet"))(cacheInterface)), "size"))(((JObject)((void * (*)(void *))JR_method(cacheInterface, "keySet"))(cacheInterface))) > 0) {
            JObject anyType;
            HashMap hashMap;
            JObject set_;
            JObject * actionNameArray;
            int size;
            this.logUtil.putF(this.IMAGE_AVAILABLE_SO_PROCESSING, this, this.PROCESS_DATA_WORKER_RESULTS);
            
            anyType = ((void (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(cacheInterface, "keySet"))(cacheInterface)), "toArray"))(((JObject)((void * (*)(void *))JR_method(cacheInterface, "keySet"))(cacheInterface)))[0];
            jtemp3 = this.getGenericProfileActions();
            hashMap = jtemp3.getHashMap();
            set_ = hashMap.keySet();
            actionNameArray = ((void (*)(void *))JR_method(set_, "toArray"))(set_);
            size = JR_len(actionNameArray);
            { int index; for (index = 0; index < size; index++) {
                JString actionNameString;
                GenericProfileAction genericProfileAction;
                GenericProfileActionScript genericProfileActionScript;
                BasicArrayList vector;
                actionNameString = ((JString)(actionNameArray[index]));
                genericProfileAction = ((GenericProfileAction)(hashMap.get_(actionNameString)));
                genericProfileActionScript = genericProfileAction.getGenericProfileActionScript();
                vector = genericProfileActionScript.getProfileActionConditionInterfaceVector();
            } }
            ((JObject)((void * (*)(void *, void *))JR_method(cacheInterface, "get_"))(cacheInterface, anyType));
        } else {
            this.logUtil.putF(this.IMAGE_NOT_AVAILABLE, this, this.PROCESS_DATA_WORKER_RESULTS);
        }
   }
   virtual void process()
   {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS);
        this.startDataWorkers();
        this.processDataWorkerResults();
   }
   virtual GenericProfileActions getGenericProfileActions()
   {
        return this.genericProfileActions;
   }
   virtual void setGenericProfileActions(GenericProfileActions genericProfileActions)
   {
        this.genericProfileActions = genericProfileActions;
   }
};


void TestInputAutomationCaptureWorker_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


