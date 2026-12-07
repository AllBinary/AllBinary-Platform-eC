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
// package org.allbinary.input.automation.module.osgi
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RunnableInterface"
import "LogUtil"
import "CommonStrings"
import "InputAutomationBundleActivator"
import "BasicArrayList"
import "BasicArrayListD"
import "Bundle"
import "URL"
import "StdUtil"
import "HashMap"
import "File"
import "FileInputStream"
import "JarInputStream"
import "Manifest"
import "Constants"
import "BasicFileFilterUtil"
import "FileFilter"
import "SubDirectory"
import "FileWrapperUtil"
import "BundleContext"
import "CommonLabels"
import "Set"
import "TimeDelayHelper"

public class InputAutomationNewBundleRunnable : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   InputAutomationBundleActivator inputAutomationBundleActivator;
   bool running;
   BasicArrayList fileBasicArrayList;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RunnableInterface") || !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }

   void jfields_InputAutomationNewBundleRunnable()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   InputAutomationNewBundleRunnable jinit_InputAutomationNewBundleRunnable_1(InputAutomationBundleActivator inputAutomationBundleActivator)
   {
      jinit_JObject_0();
      jfields_InputAutomationNewBundleRunnable();
      {
        this.inputAutomationBundleActivator = inputAutomationBundleActivator;
        this.fileBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   virtual void setThread(Thread thread)
   {
   }
   virtual bool isRunning()
   {
        return this.running;
   }
   virtual void setRunning(bool running)
   {
        this.running = running;
   }
   void updateModules()
   {
        BasicArrayList list;
        int size;
        JObject bundle;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("updateModules"));
        list = this.findNewModules();
        size = list.size();
        bundle = null;
        { int index; for (index = 0; index < size; index++) {
            bundle = this.install(((URL)(list.get_(index))));
            if (bundle != null) {
                ((void (*)(void *, int))JR_method(bundle, "start_1"))(bundle, InputAutomationNewBundleRunnable_MODULES_START_LEVEL);
            }
        } }
   }
   HashMap getAllJarSymbolicNameHashMap()
   {
      StdUtil jtemp1;
        HashMap hashMap;
        BasicArrayList jarFileBasicArrayList;
        int size;
        File file;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("getAllJarSymbolicNameHashMap"));
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        jarFileBasicArrayList = this.getJarModuleFileBasicArrayList();
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Jar Module Files: ")), JR_ofObject(jarFileBasicArrayList)), this, JR_lit("getAllJarSymbolicNameHashMap"));
        size = jarFileBasicArrayList.size();
        file = null;
        { int index; for (index = 0; index < size; index++) {
            file = ((File)(jarFileBasicArrayList.get_(index)));
            if (!file.isDirectory()) {
                FileInputStream fileInputStream;
                JarInputStream jarInputStream;
                Manifest manifest;
                fileInputStream = (FileInputStream { }).jinit_FileInputStream_1(file);
                jarInputStream = (JarInputStream { }).jinit_JarInputStream_1(fileInputStream);
                manifest = jarInputStream.getManifest();
                if (manifest == null) {
                } else {
                    JString symbolicName;
                    
                    symbolicName = manifest.getMainAttributes().getValue((Constants_jclinit(), Constants_BUNDLE_SYMBOLICNAME));
                    if (symbolicName != null) {
                        hashMap.put(symbolicName, (URL { }).jinit_URL_1(JR_concat(JR_ofString((InputAutomationNewBundleRunnable_jclinit(), InputAutomationNewBundleRunnable_FILE_)), JR_ofString(file.getAbsolutePath()))));
                    }
                }
            }
        } }
        return hashMap;
   }
   BasicArrayList getJarModuleFileBasicArrayList()
   {
      SubDirectory jtemp3;
        JString baseJarPath;
        JObject jarFileFilter;
        JString path;
        File file;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("getJarModuleFileBasicArrayList"));
        baseJarPath = JR_getProperty((InputAutomationNewBundleRunnable_jclinit(), InputAutomationNewBundleRunnable_JAR_DIR_PROP));
        if (baseJarPath.startsWith_1((InputAutomationNewBundleRunnable_jclinit(), InputAutomationNewBundleRunnable_FILE_))) {
            baseJarPath = baseJarPath.substring_1((InputAutomationNewBundleRunnable_jclinit(), InputAutomationNewBundleRunnable_FILE_).length());
        }
        jarFileFilter = BasicFileFilterUtil_getInstance1(JR_lit(".jar"));
        path = JR_concat(JR_ofString(baseJarPath), JR_ofString((InputAutomationNewBundleRunnable_jclinit(), InputAutomationNewBundleRunnable_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH)));
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Path: ")), JR_ofString(path)), this, JR_lit("getJarModuleFileBasicArrayList"));
        file = (File { }).jinit_File_1(path);
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("File: ")), JR_ofString(file.getAbsolutePath()))), JR_ofString(JR_lit(" isDirectory: ")))), JR_ofBool(file.isDirectory())), this, JR_lit("getJarModuleFileBasicArrayList"));
        jtemp3 = SubDirectory_getInstance();
        return jtemp3.search_2_FileFilterAbFile(jarFileFilter, FileWrapperUtil_wrapFile(file));
   }
   BasicArrayList getInstalledJarSymbolicNameBasicArrayList()
   {
        BasicArrayList vector;
        JObject bundleContext;
        JObject * bundleArray;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("getInstalledJarSymbolicNameBasicArrayList"));
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        bundleContext = InputAutomationBundleActivator_getBundleContext();
        bundleArray = ((JObject *)((void * (*)(void *))JR_method(bundleContext, "getBundles"))(bundleContext));
        if (bundleArray != null) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("bundleArray: ")), JR_ofInt(JR_len(bundleArray))), this, JR_lit("getInputAutomationModuleServices"));
            { int index; for (index = 0; index < JR_len(bundleArray); index++) {
                JObject bundle;
                bundle = bundleArray[index];
                vector.add(((JString)((void * (*)(void *))JR_method(bundle, "getSymbolicName"))(bundle)));
            } }
        }
        return vector;
   }
   bool isInstalled(JString symbolicName)
   {
      CommonLabels jtemp4;
        BasicArrayList list;
        int size;
        JString nextSymbolicName;
        jtemp4 = CommonLabels_getInstance();
        this.logUtil.putF(JR_concat(JR_ofString(jtemp4.START), JR_ofString(symbolicName)), this, JR_lit("isInstalled"));
        list = this.getInstalledJarSymbolicNameBasicArrayList();
        size = list.size();
        nextSymbolicName = null;
        { int index; for (index = 0; index < size; index++) {
            nextSymbolicName = ((JString)(list.get_(index)));
            if (nextSymbolicName.compareTo(symbolicName) == 0) {
                return true;
            }
        } }
        return false;
   }
   BasicArrayList findNewModules()
   {
        BasicArrayList vector;
        HashMap hashMap;
        JObject set_;
        JObject * symbolicNameArray;
        int size;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("findNewModules"));
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        hashMap = this.getAllJarSymbolicNameHashMap();
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("All: ")), JR_ofObject(hashMap)), this, JR_lit("findNewModules"));
        set_ = hashMap.keySet();
        symbolicNameArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
        size = JR_len(symbolicNameArray);
        { int index; for (index = 0; index < size; index++) {
            JString symbolicName;
            symbolicName = ((JString)(symbolicNameArray[index]));
            if (!this.isInstalled(symbolicName)) {
                vector.add(hashMap.get_(symbolicName));
            }
        } }
        return vector;
   }
   JObject install(URL url)
   {
      CommonLabels jtemp5;
        JObject bundleContext;
        jtemp5 = CommonLabels_getInstance();
        this.logUtil.putF(JR_concat(JR_ofString(jtemp5.START), JR_ofObject(url)), this, JR_lit("install"));
        bundleContext = InputAutomationBundleActivator_getBundleContext();
        return ((JObject)((void * (*)(void *, void *))JR_method(bundleContext, "installBundle"))(bundleContext, url.toString()));
   }
   virtual void run()
   {
      CommonLabels jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            TimeDelayHelper timeHelper;
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning(true);
            timeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(1000);
            while (this.isRunning()) {
                timeHelper.setStartTimeTNT();
                jtemp6 = CommonLabels_getInstance();
                this.logUtil.putF(JR_concat(JR_ofString(jtemp6.ELAPSED), JR_ofLong(timeHelper.getElapsedTNT())), this, this.commonStrings.RUN);
                this.updateModules();
                break;
            }
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.RUN);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

JString InputAutomationNewBundleRunnable_FILE_;
JString InputAutomationNewBundleRunnable_JAR_DIR_PROP;
JString InputAutomationNewBundleRunnable_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH;
int InputAutomationNewBundleRunnable_MODULES_START_LEVEL = 8;

void InputAutomationNewBundleRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InputAutomationNewBundleRunnable_FILE_ = JR_lit("file:");
   
   InputAutomationNewBundleRunnable_JAR_DIR_PROP = JR_lit("org.knopflerfish.gosg.jars");
   
   InputAutomationNewBundleRunnable_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH = JR_lit("ia/auto");
}


