// Generated Code Do Not Modify
// package org.allbinary.logic.system.os.env
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "Properties"
import "Process"
import "OperatingSystemFactory"
import "GenericOperatingSystem"
import "OperatingSystems"
import "InputStreamReader"
import "BufferedReader"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class RuntimeEnvironmentVariables : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   void jfields_RuntimeEnvironmentVariables()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   RuntimeEnvironmentVariables jinit_RuntimeEnvironmentVariables_0()
   {
      jinit_JObject_0();
      jfields_RuntimeEnvironmentVariables();
      {
      }
      return this;
   }
   virtual JString getTest1()
   {
        return JR_getProperty(JR_lit("java.java.home"));
   }
   virtual JString getVariable(JString var)
   {
        Properties environmentVariables;
        environmentVariables = this.get_();
        return environmentVariables.getProperty_1(var);
   }
   virtual Properties get_()
   {
      OperatingSystemFactory jtemp1;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Process process;
            Properties environmentVariables;
            GenericOperatingSystem operatingSystemInterface;
            JString osName;
            JString linuxCommand;
            JString windowsCommand;
            JString solarisCommand;
            OperatingSystems operatingSystems;
            InputStreamReader processInputStreamReader;
            BufferedReader bufferedReader;
            JString keyValuePair;
            process = null;
            environmentVariables = (Properties { }).jinit_Properties_0();
            jtemp1 = OperatingSystemFactory_getInstance();
            operatingSystemInterface = jtemp1.getOperatingSystemInstance();
            osName = operatingSystemInterface.getName();
            linuxCommand = JR_lit("env");
            windowsCommand = JR_lit("cmd.exe /c set");
            solarisCommand = linuxCommand;
            operatingSystems = OperatingSystems_getInstance();
            if (osName.compareTo(operatingSystems.LINUX) == 0) {
                
                process = Runtime_getRuntime().exec(linuxCommand);
            } else if (osName.indexOf_1(operatingSystems.WINDOWS) >= 0) {
                
                process = Runtime_getRuntime().exec(windowsCommand);
            } else if (osName.compareTo(operatingSystems.SOLARIS) == 0) {
                
                process = Runtime_getRuntime().exec(solarisCommand);
            } else {
                JR_throw((Exception { }).jinit_Exception_0());
            }
            processInputStreamReader = (InputStreamReader { }).jinit_InputStreamReader_1(process.getInputStream());
            bufferedReader = (BufferedReader { }).jinit_BufferedReader_1(processInputStreamReader);
            keyValuePair = null;
            while (((keyValuePair = bufferedReader.readLine())) != null) {
                int index;
                JString key;
                JString value;
                index = keyValuePair.indexOfChar_1(((uint16) '='));
                key = keyValuePair.substring_2(0, index);
                value = keyValuePair.substring_1(index + 1);
                environmentVariables.put(key, value);
            }
            { Properties jreturnValue = environmentVariables; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.OSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("get()"), e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString getTempDir()
   {
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            { JString jreturnValue = JR_getProperty(JR_lit("java.io.tmpdir")); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.OSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getTempDir()"), e);
            }
            return null;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString getLibraryPath()
   {
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            { JString jreturnValue = JR_getProperty(JR_lit("java.library.path")); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.OSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getLibraryPath()"), e);
            }
            return null;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JString getClassPath()
   {
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            { JString jreturnValue = JR_getProperty(JR_lit("java.class.path")); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.OSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getClassPath()"), e);
            }
            return null;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void updateLibraryPath(JString libPath)
   {
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            JString existingPath;
            existingPath = this.getLibraryPath();
            System_setProperty(JR_lit("java.library.path"), JR_concat(JR_ofString(JR_concat(JR_ofString(libPath), JR_ofString(JR_lit(":")))), JR_ofString(existingPath)));
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.OSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("updateLibraryPath()"), e);
            }
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JString getUserHome()
   {
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            { JString jreturnValue = JR_getProperty(JR_lit("user.home")); JR_pop(&jtry6); return jreturnValue; }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.OSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getUserHome()"), e);
            }
            return null;
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   virtual JString getUserDir()
   {
      LogConfigTypeFactory jtemp11;
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            { JString jreturnValue = JR_getProperty(JR_lit("user.dir")); JR_pop(&jtry7); return jreturnValue; }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.OSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getUserDir()"), e);
            }
            return null;
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   virtual void set_()
   {
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.OSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("get()"), e);
            }
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
   virtual void setVariable(JString var, JString val)
   {
      OperatingSystemFactory jtemp13;
      LogConfigTypeFactory jtemp15;
        {
            JR_Frame jtry9;
            Throwable jrethrow9 = null;
            JR_push(&jtry9);
            if (setjmp(jtry9.buf) == 0) {
            Process process;
            GenericOperatingSystem operatingSystemInterface;
            OperatingSystems operatingSystems;
            JString osName;
            JString windowsCommand;
            process = null;
            jtemp13 = OperatingSystemFactory_getInstance();
            operatingSystemInterface = jtemp13.getOperatingSystemInstance();
            operatingSystems = OperatingSystems_getInstance();
            osName = operatingSystemInterface.getName();
            windowsCommand = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("cmd.exe /c set")), JR_ofString(var))), JR_ofString(JR_lit("=")))), JR_ofString(val));
            if (osName.compareTo(operatingSystems.LINUX) == 0) {
                JR_throw((Exception { }).jinit_Exception_0());
            } else if (osName.indexOf_1(operatingSystems.WINDOWS) >= 0) {
                
                process = Runtime_getRuntime().exec(windowsCommand);
            } else if (osName.compareTo(operatingSystems.SOLARIS) == 0) {
                JR_throw((Exception { }).jinit_Exception_0());
            } else {
                JR_throw((Exception { }).jinit_Exception_0());
            }
            JR_pop(&jtry9);
            } else {
            Throwable jcaught9 = jtry9.exception;
            if (JR_isA(jcaught9, class(Exception))) {
            Exception e = (Exception)jcaught9;
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.OSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("setVariable()"), e);
            }
            }
            else jrethrow9 = jcaught9;
            }
            if (jrethrow9 != null) JR_throw(jrethrow9);
        }
   }
};


void RuntimeEnvironmentVariables_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


