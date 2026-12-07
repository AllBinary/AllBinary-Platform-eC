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
// package org.allbinary.input.automation.module.generic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbstractInputAutomationWorker"
import "LogUtil"
import "GenericProfile"
import "GenericProfileCaptureWorkerFactory"
import "ImageComparisonWorker"
import "MotionRectanglesWorker"
import "BasicArrayList"
import "GenericProfileDataWorkerType"
import "InputAutomationActionInterface"
import "MotionRectangleConstraintsInterface"
import "ImageComparatorConstraintsInterface"
import "CapturedBufferedImagesCacheSingleton"
import "J2SECacheInterface"
import "HashMap"
import "Set"
import "GenericProfileAction"
import "GenericProfileActionScript"
import "CaptureWorkerUtil"

public class GenericInputAutomationWorker : AbstractInputAutomationWorker
{
public:
   LogUtil logUtil;
   JString PROCESS_DATA_WORKER_RESULTS;
   Long lastFrame;
   Long frame;
   GenericProfile genericProfile;

   void jfields_GenericInputAutomationWorker()
   {
    this.logUtil = LogUtil_getInstance();
    this.PROCESS_DATA_WORKER_RESULTS = JR_lit("processDataWorkerResults");
    this.lastFrame = (Long { }).jinit_Long_1(-1);
   }
   GenericInputAutomationWorker jinit_GenericInputAutomationWorker_4(JObject inputAutomationActionInterface, GenericProfile genericProfile, JObject motionRectangleConstraintsInterface, JObject imageComparatorConstraintsInterface)
   {
      GenericProfile jtemp1;
      ImageComparisonWorker jtemp2;
      JObject jtemp3;
      {
        BasicArrayList vector;
        int size;
        jinit_AbstractInputAutomationWorker_1(inputAutomationActionInterface);
        jfields_GenericInputAutomationWorker();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.setCaptureWorker(GenericProfileCaptureWorkerFactory_getInstance1(genericProfile));
        this.setInputAutomationActionInterface(inputAutomationActionInterface);
        this.setImageComparisonWorker((ImageComparisonWorker { }).jinit_ImageComparisonWorker_1(imageComparatorConstraintsInterface));
        this.setMotionRectanglesWorker((MotionRectanglesWorker { }).jinit_MotionRectanglesWorker_1(motionRectangleConstraintsInterface));
        this.setGenericProfile(genericProfile);
        jtemp1 = this.getGenericProfile();
        vector = jtemp1.getGenericProfileDataWorkerTypeVector();
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            GenericProfileDataWorkerType genericProfileDataWorkerType;
            genericProfileDataWorkerType = ((GenericProfileDataWorkerType)(vector.get_(index)));
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Adding Listener: ")), JR_ofObject(genericProfileDataWorkerType)), this, this.commonStrings.CONSTRUCTOR);
            if (genericProfileDataWorkerType == (GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_COMPARISON)) {
                jtemp3 = this.getCaptureWorker();
                ((void (*)(void *, void *))JR_method(jtemp3, "addListenerInterface"))(jtemp3, this.getImageComparisonWorker());
            } else if (genericProfileDataWorkerType == (GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_MOTION)) {
                jtemp2 = this.getImageComparisonWorker();
                jtemp2.addListenerInterface(this.getMotionRectanglesWorker());
            }
        } }
      }
      return this;
   }
   virtual void processDataWorkerResults()
   {
      JObject jtemp4;
      GenericProfileActions jtemp5;
      GenericProfile jtemp6;
        JObject cacheInterface;
        JObject * keyArray;
        this.logUtil.putF(this.commonStrings.START, this, this.PROCESS_DATA_WORKER_RESULTS);
        this.waitForDataWorkers();
        cacheInterface = ((JObject)(CapturedBufferedImagesCacheSingleton_getInstance()));
        jtemp4 = ((JObject)((void * (*)(void *))JR_method(cacheInterface, "keySet"))(cacheInterface));
        keyArray = ((JObject *)((void * (*)(void *))JR_method(jtemp4, "toArray"))(jtemp4));
        if (JR_len(keyArray) > 0) {
            this.logUtil.putF(JR_lit("Image Available"), this, this.PROCESS_DATA_WORKER_RESULTS);
            this.setFrame(((Long)(keyArray[JR_len(keyArray) - 1])));
            if (this.getFrame() > this.lastFrame) {
                HashMap hashMap;
                JObject set_;
                JObject * actionNameArray;
                int size;
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Processing new frame: ")), JR_ofObject(this.getFrame())), this, this.PROCESS_DATA_WORKER_RESULTS);
                jtemp6 = this.getGenericProfile();
                jtemp5 = jtemp6.getGenericProfileActions();
                hashMap = jtemp5.getHashMap();
                set_ = hashMap.keySet();
                this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Processing ")), JR_ofInt(((int (*)(void *))JR_method(set_, "size"))(set_)))), JR_ofString(JR_lit("Actions"))), this, this.PROCESS_DATA_WORKER_RESULTS);
                actionNameArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
                size = JR_len(actionNameArray);
                { int index; for (index = 0; index < size; index++) {
                    JString actionNameString;
                    GenericProfileAction genericProfileAction;
                    GenericProfileActionScript genericProfileActionScript;
                    BasicArrayList vector;
                    actionNameString = ((JString)(actionNameArray[index]));
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Processing Action: ")), JR_ofString(actionNameString)), this, this.PROCESS_DATA_WORKER_RESULTS);
                    genericProfileAction = ((GenericProfileAction)(hashMap.get_(actionNameString)));
                    genericProfileActionScript = genericProfileAction.getGenericProfileActionScript();
                    vector = genericProfileActionScript.getProfileActionConditionInterfaceVector();
                    CaptureWorkerUtil_processProfileActionConditions(vector, this.getFrame());
                } }
                this.lastFrame = this.getFrame();
            }
        } else {
            this.logUtil.putF(JR_lit("Image Not Available"), this, this.PROCESS_DATA_WORKER_RESULTS);
        }
   }
   virtual void process()
   {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS);
        this.startDataWorkers();
        this.processDataWorkerResults();
   }
   virtual GenericProfile getGenericProfile()
   {
        return this.genericProfile;
   }
   virtual void setGenericProfile(GenericProfile genericProfile)
   {
        this.genericProfile = genericProfile;
   }
   virtual Long getFrame()
   {
        return this.frame;
   }
   virtual void setFrame(Long frame)
   {
        this.frame = frame;
   }
};


void GenericInputAutomationWorker_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


