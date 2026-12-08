// Generated Code Do Not Modify
// package org.allbinary.android
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "View"
import "Activity"
import "ViewGroup"

public class ViewSwapper : JObject
{
public:
   int rootViewId;
   Activity activity;
   int currentMainViewId;
   View * mainViewArray;
   View * topViewArray;

   void jfields_ViewSwapper()
   {
    this.currentMainViewId = -1;
    this.mainViewArray = (ViewSwapper_jclinit(), ViewSwapper_NULL_VIEW_ARRAY);
    this.topViewArray = (ViewSwapper_jclinit(), ViewSwapper_NULL_VIEW_ARRAY);
   }
   ViewSwapper jinit_ViewSwapper_2(Activity activity, int rootViewId)
   {
      jinit_JObject_0();
      jfields_ViewSwapper();
      {
        this.activity = activity;
        this.rootViewId = rootViewId;
      }
      return this;
   }
   virtual void setMainViews(View * viewArray)
   {
        this.mainViewArray = viewArray;
   }
   virtual void setTopViewArray(View * topViewArray)
   {
        this.topViewArray = topViewArray;
   }
   virtual void setMainView(int id)
   {
      View jtemp1;
      View jtemp2;
        ViewGroup viewGroup;
        viewGroup = ((ViewGroup)(this.activity.findViewById(this.rootViewId)));
        if (id != this.currentMainViewId) {
            { int index; for (index = 0; index < JR_len(this.topViewArray); index++) {
                viewGroup.removeView(this.topViewArray[index]);
            } }
            { int index; for (index = 0; index < JR_len(this.mainViewArray); index++) {
                jtemp1 = this.mainViewArray[index];
                if (id != jtemp1.getId()) {
                    viewGroup.removeView(this.mainViewArray[index]);
                }
            } }
            { int index; for (index = 0; index < JR_len(this.mainViewArray); index++) {
                jtemp2 = this.mainViewArray[index];
                if (id == jtemp2.getId()) {
                    viewGroup.addView(this.mainViewArray[index]);
                    this.currentMainViewId = id;
                }
            } }
            { int index; for (index = 0; index < JR_len(this.topViewArray); index++) {
                viewGroup.addView(this.topViewArray[index]);
            } }
        }
   }
};

View * ViewSwapper_NULL_VIEW_ARRAY;

void ViewSwapper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ViewSwapper_NULL_VIEW_ARRAY = ((View *) JR_newArray(sizeof(View), 0));
}


