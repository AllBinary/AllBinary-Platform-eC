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
// package org.allbinary.graphics.j2me
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JFrame"
import "FileJDialogListenerInterface"
import "HashMapJDialogListenerInterface"
import "KeyListener"
import "LogUtil"
import "CommonStrings"
import "GuiLog"
import "XslHelper"
import "FileJDialog"
import "RotateJDialog"
import "Dimension"
import "JToolBar"
import "JButton"
import "JPanel"
import "JTabbedPane"
import "JLabel"
import "JMenuBar"
import "JMenu"
import "JMenuItem"
import "WindowAdapter"
import "WindowEvent"
import "ActionListener"
import "ActionEvent"
import "MouseAdapter"
import "MouseEvent"
import "BorderLayout"
import "GridLayout"
import "ChangeListener"
import "ChangeEvent"
import "CommonLabels"
import "MyCanvasEventService"
import "MyCanvasEvent"
import "MyCanvasEventSource"
import "DomHelper"
import "Document"
import "WorkAreaJPanel"
import "WorkAreaDom"
import "WorkAreaJPanelInterface"
import "File"
import "NewWorkAreaJDialog"
import "LOGGING"
import "HashMap"
import "KeyEvent"
import "AngleFactory"
import "SmallIntegerSingletonFactory"

public class MyFrame : JFrame
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   GuiLog guiLog;
   XslHelper xslHelper;
   JString JAVA_TEMPLATE;
   JString SAVEEXTENSION;
   JString JAVAEXTENSION;
   FileJDialog fileJDialog;
   RotateJDialog rotateJDialog;
   JButton animateJButton;
   JMenuItem autoDamageJMenuItem;
   JMenuItem autoExplodeJMenuItem;
   JMenuItem autoGrowJMenuItem;
   JMenuItem autoRotateGenerationJMenuItem;
   JMenuItem autoSheildMenuItem;
   JMenuItem autoShrinkJMenuItem;
   JMenuItem centerJMenuItem;
   JMenuItem copyJMenuItem1;
   JMenuItem exitJMenuItem;
   JMenuItem explodeAllJMenuItem;
   JMenuItem exportJMenuItem1;
   JMenu fileJMenu;
   JMenu frameJMenu;
   JMenu generateJMenu;
   JMenuItem insertAfterJMenuItem;
   JMenuItem insertBeforeJMenuItem;
   JButton jButton1;
   JButton jButton2;
   JButton jButton3;
   JButton jButton4;
   JButton jButton41;
   JButton jButton5;
   JMenu jMenu1;
   JMenuItem jMenuItem1;
   JPanel jPanel1;
   JTabbedPane jTabbedPane;
   JToolBar jToolBar1;
   JPanel mainJPanel;
   JMenuBar menuJMenuBar;
   JMenuItem newJMenuItem;
   JMenuItem nextFrameJMenuItem;
   JMenu objectJMenu;
   JButton openJButton;
   JMenuItem openJMenuItem;
   JButton playJButton;
   JMenuItem previousFrameJMenuItem;
   JMenuItem removeJMenuItem;
   JMenuItem saveAsJMenuItem;
   JButton saveJButton;
   JMenuItem saveJMenuItem;
   JPanel statusJPanel;
   JButton stopJjButton;
   JMenu viewJMenu;
   JMenuItem zoomInJMenuItem;
   JMenuItem zoomOutJMenuItem;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "FileJDialogListenerInterface") || !strcmp(jname, "HashMapJDialogListenerInterface") || !strcmp(jname, "KeyListener") || !strcmp(jname, "SWTEventListener") || !strcmp(jname, "EventListener") || JFrame::jimplements(jname);
   }

   void jfields_MyFrame()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.guiLog = GuiLog_getInstance();
    this.xslHelper = XslHelper_getInstance();
    this.JAVA_TEMPLATE = JR_lit("svgExport.xsl");
    this.SAVEEXTENSION = JR_lit(".gxml");
    this.JAVAEXTENSION = JR_lit(".javax");
   }
   MyFrame jinit_MyFrame_0()
   {
      jinit_JFrame_0();
      jfields_MyFrame();
      {
        this.initComponents();
        this.setSize((Dimension { }).jinit_Dimension_2(550, 400));
        this.mainJPanel.setSize((Dimension { }).jinit_Dimension_2(550, 400));
        this.jTabbedPane.setSize((Dimension { }).jinit_Dimension_2(550, 400));
        this.fileJDialog = (FileJDialog { }).jinit_FileJDialog_0();
        this.fileJDialog.addFinishedListener(this);
        this.rotateJDialog = (RotateJDialog { }).jinit_RotateJDialog_2(this, false);
      }
      return this;
   }
   void initComponents()
   {
      CommonLabels jtemp4;
        this.jToolBar1 = (JToolBar { }).jinit_JToolBar_0();
        this.jButton2 = (JButton { }).jinit_JButton_0();
        this.saveJButton = (JButton { }).jinit_JButton_0();
        this.jButton1 = (JButton { }).jinit_JButton_0();
        this.openJButton = (JButton { }).jinit_JButton_0();
        this.jButton3 = (JButton { }).jinit_JButton_0();
        this.jButton4 = (JButton { }).jinit_JButton_0();
        this.jButton41 = (JButton { }).jinit_JButton_0();
        this.jButton5 = (JButton { }).jinit_JButton_0();
        this.animateJButton = (JButton { }).jinit_JButton_0();
        this.playJButton = (JButton { }).jinit_JButton_0();
        this.stopJjButton = (JButton { }).jinit_JButton_0();
        this.jPanel1 = (JPanel { }).jinit_JPanel_0();
        this.mainJPanel = (JPanel { }).jinit_JPanel_0();
        this.jTabbedPane = (JTabbedPane { }).jinit_JTabbedPane_0();
        this.statusJPanel = (JPanel { }).jinit_JPanel_0();
        MyFrame_statusJLabel = (JLabel { }).jinit_JLabel_0();
        this.menuJMenuBar = (JMenuBar { }).jinit_JMenuBar_0();
        this.fileJMenu = (JMenu { }).jinit_JMenu_0();
        this.newJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.openJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.saveJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.saveAsJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.exportJMenuItem1 = (JMenuItem { }).jinit_JMenuItem_0();
        this.exitJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.viewJMenu = (JMenu { }).jinit_JMenu_0();
        this.zoomInJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.zoomOutJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.objectJMenu = (JMenu { }).jinit_JMenu_0();
        this.explodeAllJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.frameJMenu = (JMenu { }).jinit_JMenu_0();
        this.previousFrameJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.nextFrameJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.removeJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.copyJMenuItem1 = (JMenuItem { }).jinit_JMenuItem_0();
        this.insertAfterJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.insertBeforeJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.generateJMenu = (JMenu { }).jinit_JMenu_0();
        this.centerJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.autoDamageJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.autoExplodeJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.autoGrowJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.jMenuItem1 = (JMenuItem { }).jinit_JMenuItem_0();
        this.autoRotateGenerationJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.autoSheildMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.autoShrinkJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.jMenu1 = (JMenu { }).jinit_JMenu_0();
        this.addWindowListener(null /* Java anonymous class of WindowAdapter: not converted */);
        this.jButton2.setText(JR_lit("New"));
        this.jButton2.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jToolBar1.add(this.jButton2);
        this.saveJButton.setText(JR_lit("Save"));
        this.saveJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jToolBar1.add(this.saveJButton);
        this.jButton1.setText(JR_lit("Export"));
        this.jButton1.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jToolBar1.add(this.jButton1);
        this.openJButton.setText(JR_lit("Open"));
        this.openJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jToolBar1.add(this.openJButton);
        this.jButton3.setText(JR_lit("Copy"));
        this.jToolBar1.add(this.jButton3);
        this.jButton4.setText(JR_lit("Insert Before"));
        this.jToolBar1.add(this.jButton4);
        this.jButton41.setText(JR_lit("Insert After"));
        this.jToolBar1.add(this.jButton41);
        this.jButton5.setText(JR_lit("Delete"));
        this.jToolBar1.add(this.jButton5);
        this.animateJButton.setText(JR_lit("AnimateEdit"));
        this.jToolBar1.add(this.animateJButton);
        this.playJButton.setText(JR_lit("Play"));
        this.playJButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.jToolBar1.add(this.playJButton);
        this.stopJjButton.setText(JR_lit("Stop"));
        this.stopJjButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.jToolBar1.add(this.stopJjButton);
        
        this.getContentPane().add(this.jToolBar1, BorderLayout_NORTH);
        this.jPanel1.setLayout((GridLayout { }).jinit_GridLayout_2(1, 0));
        this.mainJPanel.setLayout((GridLayout { }).jinit_GridLayout_2(1, 0));
        this.jTabbedPane.setMinimumSize((Dimension { }).jinit_Dimension_2(550, 400));
        this.jTabbedPane.addChangeListener(null /* Java anonymous class of ChangeListener: not converted */);
        this.mainJPanel.add(this.jTabbedPane);
        this.jPanel1.add(this.mainJPanel);
        
        this.getContentPane().add(this.jPanel1, BorderLayout_CENTER);
        this.statusJPanel.setLayout((GridLayout { }).jinit_GridLayout_2(1, 0));
        MyFrame_statusJLabel.setText(JR_lit("Status Bar"));
        this.statusJPanel.add(MyFrame_statusJLabel);
        
        this.getContentPane().add(this.statusJPanel, BorderLayout_SOUTH);
        this.fileJMenu.setText(JR_lit("File"));
        this.fileJMenu.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.newJMenuItem.setText(JR_lit("New"));
        this.newJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.fileJMenu.add(this.newJMenuItem);
        this.openJMenuItem.setText(JR_lit("Open"));
        this.openJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.fileJMenu.add(this.openJMenuItem);
        this.saveJMenuItem.setText(JR_lit("Save"));
        this.saveJMenuItem.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.fileJMenu.add(this.saveJMenuItem);
        this.saveAsJMenuItem.setText(JR_lit("SaveAs"));
        this.fileJMenu.add(this.saveAsJMenuItem);
        this.exportJMenuItem1.setText(JR_lit("Export"));
        this.exportJMenuItem1.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.fileJMenu.add(this.exportJMenuItem1);
        this.exitJMenuItem.setText(JR_lit("Exit"));
        this.exitJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.fileJMenu.add(this.exitJMenuItem);
        this.menuJMenuBar.add(this.fileJMenu);
        this.viewJMenu.setText(JR_lit("View"));
        this.zoomInJMenuItem.setText(JR_lit("Zoom In"));
        this.zoomInJMenuItem.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.viewJMenu.add(this.zoomInJMenuItem);
        this.zoomOutJMenuItem.setText(JR_lit("Zoom Out"));
        this.zoomOutJMenuItem.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.viewJMenu.add(this.zoomOutJMenuItem);
        this.menuJMenuBar.add(this.viewJMenu);
        this.objectJMenu.setText(JR_lit("Objects"));
        this.explodeAllJMenuItem.setText(JR_lit("Explode All"));
        this.explodeAllJMenuItem.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.objectJMenu.add(this.explodeAllJMenuItem);
        this.menuJMenuBar.add(this.objectJMenu);
        this.frameJMenu.setText(JR_lit("Frame"));
        this.frameJMenu.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.previousFrameJMenuItem.setText(JR_lit("Previous"));
        this.frameJMenu.add(this.previousFrameJMenuItem);
        jtemp4 = CommonLabels_getInstance();
        this.nextFrameJMenuItem.setText(jtemp4.NEXT);
        this.frameJMenu.add(this.nextFrameJMenuItem);
        this.removeJMenuItem.setText(JR_lit("Remove"));
        this.frameJMenu.add(this.removeJMenuItem);
        this.copyJMenuItem1.setText(JR_lit("Copy"));
        this.frameJMenu.add(this.copyJMenuItem1);
        this.insertAfterJMenuItem.setText(JR_lit("Ins After"));
        this.frameJMenu.add(this.insertAfterJMenuItem);
        this.insertBeforeJMenuItem.setText(JR_lit("Ins Before"));
        this.frameJMenu.add(this.insertBeforeJMenuItem);
        this.menuJMenuBar.add(this.frameJMenu);
        this.generateJMenu.setText(JR_lit("Generate"));
        this.centerJMenuItem.setText(JR_lit("Center"));
        this.centerJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.generateJMenu.add(this.centerJMenuItem);
        this.autoDamageJMenuItem.setText(JR_lit("Damage"));
        this.generateJMenu.add(this.autoDamageJMenuItem);
        this.autoExplodeJMenuItem.setText(JR_lit("Explode"));
        this.autoExplodeJMenuItem.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.generateJMenu.add(this.autoExplodeJMenuItem);
        this.autoGrowJMenuItem.setText(JR_lit("Grow"));
        this.generateJMenu.add(this.autoGrowJMenuItem);
        this.jMenuItem1.setText(JR_lit("Mirror"));
        this.jMenuItem1.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.generateJMenu.add(this.jMenuItem1);
        this.autoRotateGenerationJMenuItem.setText(JR_lit("Rotate"));
        this.autoRotateGenerationJMenuItem.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.generateJMenu.add(this.autoRotateGenerationJMenuItem);
        this.autoSheildMenuItem.setText(JR_lit("Shield"));
        this.generateJMenu.add(this.autoSheildMenuItem);
        this.autoShrinkJMenuItem.setText(JR_lit("Shrink"));
        this.generateJMenu.add(this.autoShrinkJMenuItem);
        this.menuJMenuBar.add(this.generateJMenu);
        this.jMenu1.setText(JR_lit("Help"));
        this.menuJMenuBar.add(this.jMenu1);
        this.setJMenuBar(this.menuJMenuBar);
        this.pack();
   }
   void explodeAllJMenuItemMousePressed(MouseEvent evt)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            MyCanvasEventService_fire((MyCanvasEvent { }).jinit_MyCanvasEvent_1(((JObject)((MyCanvasEventSource { }).jinit_MyCanvasEventSource_2((MyCanvasEventService_jclinit(), MyCanvasEventService_EXPLODE), null)))));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("explodeAllJMenuItemMousePressed"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void autoExplodeJMenuItemMousePressed(MouseEvent evt)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            MyCanvasEventService_fire((MyCanvasEvent { }).jinit_MyCanvasEvent_1(((JObject)((MyCanvasEventSource { }).jinit_MyCanvasEventSource_2((MyCanvasEventService_jclinit(), MyCanvasEventService_AUTOEXPLODE), null)))));
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("autoExplodeJMenuItemMousePressed"), e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   void stopJjButtonMousePressed(MouseEvent evt)
   {
      JObject jtemp5;
        jtemp5 = this.getSelectedWorkArea();
        ((void (*)(void *))JR_method(jtemp5, "stop"))(jtemp5);
   }
   void playJButtonMousePressed(MouseEvent evt)
   {
      JObject jtemp6;
        jtemp6 = this.getSelectedWorkArea();
        ((void (*)(void *))JR_method(jtemp6, "play"))(jtemp6);
   }
   void autoRotateGenerationJMenuItemMousePressed(MouseEvent evt)
   {
        this.rotateJDialog.setVisible(true);
   }
   void zoomOutJMenuItemMousePressed(MouseEvent evt)
   {
      JObject jtemp7;
        jtemp7 = this.getSelectedWorkArea();
        ((void (*)(void *, int))JR_method(jtemp7, "changeZoom"))(jtemp7, -1);
   }
   void zoomInJMenuItemMousePressed(MouseEvent evt)
   {
      JObject jtemp8;
        jtemp8 = this.getSelectedWorkArea();
        ((void (*)(void *, int))JR_method(jtemp8, "changeZoom"))(jtemp8, 1);
   }
   void openJMenuItemActionPerformed(ActionEvent evt)
   {
        this.openGraphics();
   }
   void exportJMenuItem1ActionPerformed(ActionEvent evt)
   {
        this.export();
   }
   void saveJMenuItemMousePressed(MouseEvent evt)
   {
        this.save();
   }
   void jTabbedPaneStateChanged(ChangeEvent evt)
   {
        this.updateSelectedWorkArea();
   }
   void frameJMenuActionPerformed(ActionEvent evt)
   {
   }
   void exitJMenuItemActionPerformed(ActionEvent evt)
   {
        JR_exit(0);
   }
   void newJMenuItemActionPerformed(ActionEvent evt)
   {
        this.newGraphics();
   }
   void fileJMenuActionPerformed(ActionEvent evt)
   {
   }
   void exitForm(WindowEvent evt)
   {
        JR_exit(0);
   }
   void openJButtonActionPerformed(ActionEvent evt)
   {
        this.openGraphics();
   }
   void jButton2ActionPerformed(ActionEvent evt)
   {
        this.newGraphics();
   }
   void centerJMenuItemActionPerformed(ActionEvent evt)
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            MyCanvasEventService_fire((MyCanvasEvent { }).jinit_MyCanvasEvent_1(((JObject)((MyCanvasEventSource { }).jinit_MyCanvasEventSource_2((MyCanvasEventService_jclinit(), MyCanvasEventService_CENTER), null)))));
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("centerJMenuItemActionPerformed"), e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   void saveJButtonActionPerformed(ActionEvent evt)
   {
        this.save();
   }
   void jButton1ActionPerformed(ActionEvent evt)
   {
        this.export();
   }
   void jMenuItem1ActionPerformed(ActionEvent evt)
   {
      JObject jtemp9;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            jtemp9 = this.getSelectedWorkArea();
            ((void (*)(void *))JR_method(jtemp9, "autoMirror"))(jtemp9);
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("centerJMenuItemActionPerformed"), e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void onFiles(File * files)
   {
      DomHelper jtemp10;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Reading: ")), JR_ofObject(files)), this, JR_lit("onFiles"));
            { int index; for (index = 0; index < JR_len(files); index++) {
                Document document;
                WorkAreaJPanel workAreaJPanel;
                jtemp10 = DomHelper_getInstance();
                document = jtemp10.createDocument_1(files[index]);
                workAreaJPanel = (WorkAreaJPanel { }).jinit_WorkAreaJPanel_2((WorkAreaDom { }).jinit_WorkAreaDom_1(document), this.getSize());
                workAreaJPanel.setLayout((GridLayout { }).jinit_GridLayout_2(1, 1));
                this.add(((JObject)(workAreaJPanel)));
            } }
            this.fileJDialog.setVisible(false);
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("onFiles"), e);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   void newGraphics()
   {
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            JString newName;
            Dimension dim;
            NewWorkAreaJDialog newDialog;
            newName = JR_concat(JR_ofString(JR_lit("graphic")), JR_ofInt(MyFrame_numberOfWorkAreas));
            dim = this.getSize();
            newDialog = (NewWorkAreaJDialog { }).jinit_NewWorkAreaJDialog_4(this, false, dim, newName);
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            if (LOGGING_contains((LOGGING_jclinit(), LOGGING_MENUEVENT))) {
                this.guiLog.put_4_StringObjectStringException(this.commonStrings.EXCEPTION, this, JR_lit("newJMenuItemActionPerformed"), e);
            }
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   void openGraphics()
   {
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            this.logUtil.putF(JR_lit("Starting"), this, JR_lit("openImageJMenuItemActionPerformed"));
            this.fileJDialog.setVisible(true);
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            if (LOGGING_contains((LOGGING_jclinit(), LOGGING_MENUEVENT))) {
                this.guiLog.put_4_StringObjectStringException(this.commonStrings.EXCEPTION, this, JR_lit("open"), e);
            }
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   void export()
   {
      DomHelper jtemp11;
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            JObject workAreaJPanel;
            File file;
            Document document;
            workAreaJPanel = ((JObject)(this.jTabbedPane.getSelectedComponent()));
            file = (File { }).jinit_File_1(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString((MyFrame_jclinit(), MyFrame_SAVE_PATH)), JR_ofString(JR_lit("/")))), JR_ofString(((JString)((void * (*)(void *))JR_method(workAreaJPanel, "getName"))(workAreaJPanel))))), JR_ofString(this.JAVAEXTENSION)));
            document = ((Document)((void * (*)(void *))JR_method(workAreaJPanel, "toDocument"))(workAreaJPanel));
            jtemp11 = DomHelper_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Export: ")), JR_ofString(jtemp11.toString1(document))), this, JR_lit("exportJMenuItem1ActionPerformed"));
            this.xslHelper.export(file, JR_concat(JR_ofString(JR_concat(JR_ofString((MyFrame_jclinit(), MyFrame_TEMPLATE_EXPORT_PATH)), JR_ofString(JR_lit("/")))), JR_ofString(this.JAVA_TEMPLATE)), document);
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            if (LOGGING_contains((LOGGING_jclinit(), LOGGING_MENUEVENT))) {
                this.guiLog.put_4_StringObjectStringException(this.commonStrings.EXCEPTION, this, JR_lit("export"), e);
            }
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
   void save()
   {
      DomHelper jtemp12;
        {
            JR_Frame jtry9;
            Throwable jrethrow9 = null;
            JR_push(&jtry9);
            if (setjmp(jtry9.buf) == 0) {
            JObject workAreaJPanel;
            workAreaJPanel = ((JObject)(this.jTabbedPane.getSelectedComponent()));
            jtemp12 = DomHelper_getInstance();
            jtemp12.save((File { }).jinit_File_1(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString((MyFrame_jclinit(), MyFrame_SAVE_PATH)), JR_ofString(JR_lit("/")))), JR_ofString(((JString)((void * (*)(void *))JR_method(workAreaJPanel, "getName"))(workAreaJPanel))))), JR_ofString(this.SAVEEXTENSION))), ((Document)((void * (*)(void *))JR_method(workAreaJPanel, "toDocument"))(workAreaJPanel)));
            JR_pop(&jtry9);
            } else {
            Throwable jcaught9 = jtry9.exception;
            if (JR_isA(jcaught9, class(Exception))) {
            Exception e = (Exception)jcaught9;
            if (LOGGING_contains((LOGGING_jclinit(), LOGGING_MENUEVENT))) {
                this.guiLog.put_4_StringObjectStringException(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
            }
            }
            else jrethrow9 = jcaught9;
            }
            if (jrethrow9 != null) JR_throw(jrethrow9);
        }
   }
   virtual void onHashMap(HashMap hashMap)
   {
      JObject jtemp13;
        Integer angleIncrementInteger;
        Integer totalRotationInteger;
        angleIncrementInteger = ((Integer)(hashMap.get_(Integer_valueOf_1(0))));
        totalRotationInteger = ((Integer)(hashMap.get_(Integer_valueOf_1(1))));
        jtemp13 = this.getSelectedWorkArea();
        ((void (*)(void *, int, int))JR_method(jtemp13, "autoRotate"))(jtemp13, angleIncrementInteger.intValue(), totalRotationInteger.intValue());
   }
   JObject getSelectedWorkArea()
   {
        return ((JObject)(this.jTabbedPane.getSelectedComponent()));
   }
   virtual void updateSelectedWorkArea()
   {
        int numberOfTabs;
        JObject workAreaJPanel;
        numberOfTabs = this.jTabbedPane.getTabCount();
        { int index; for (index = 0; index < numberOfTabs; index++) {
            JObject workAreaJPanel;
            workAreaJPanel = ((JObject)(this.jTabbedPane.getComponentAt(index)));
            ((void (*)(void *))JR_method(workAreaJPanel, "deselect"))(workAreaJPanel);
        } }
        workAreaJPanel = ((JObject)(this.jTabbedPane.getSelectedComponent()));
        if (workAreaJPanel != null) {
            ((void (*)(void *))JR_method(workAreaJPanel, "select"))(workAreaJPanel);
        }
   }
   virtual void add(JObject newCanvasInterface)
   {
        {
            JR_Frame jtry10;
            Throwable jrethrow10 = null;
            JR_push(&jtry10);
            if (setjmp(jtry10.buf) == 0) {
            Thread animationThread;
            MyFrame_numberOfWorkAreas++;
            if (MyFrame_numberOfWorkAreas == MyFrame_MAXWORKAREAS) {
                JR_throw((Exception { }).jinit_Exception_0());
            }
            this.jTabbedPane.addTab(((JString)((void * (*)(void *))JR_method(newCanvasInterface, "getName"))(newCanvasInterface)), ((JPanel)(newCanvasInterface)));
            this.jTabbedPane.setSelectedComponent(((JPanel)(newCanvasInterface)));
            animationThread = (Thread { }).jinit_Thread_1_Runnable(((JObject)(newCanvasInterface)));
            animationThread.start();
            this.updateSelectedWorkArea();
            JR_pop(&jtry10);
            } else {
            Throwable jcaught10 = jtry10.exception;
            if (JR_isA(jcaught10, class(Exception))) {
            Exception e = (Exception)jcaught10;
            if (LOGGING_contains((LOGGING_jclinit(), LOGGING_GRAPHICSCREATION))) {
                this.guiLog.put_4_StringObjectStringException(this.commonStrings.EXCEPTION, this, JR_lit("addNewCanvas"), e);
            }
            }
            else jrethrow10 = jcaught10;
            }
            if (jrethrow10 != null) JR_throw(jrethrow10);
        }
   }
   virtual void keyPressed(KeyEvent keyEvent)
   {
      JObject jtemp14;
        jtemp14 = this.getSelectedWorkArea();
        ((void (*)(void *, void *))JR_method(jtemp14, "keyPressed"))(jtemp14, keyEvent);
   }
   virtual void keyReleased(KeyEvent keyEvent)
   {
   }
   virtual void keyTyped(KeyEvent keyEvent)
   {
   }
};

int MyFrame_MAXWORKAREAS = 10;
int MyFrame_numberOfWorkAreas = 0;
JString MyFrame_PATH;
JString MyFrame_SAVE_PATH;
JString MyFrame_TEMPLATE_EXPORT_PATH;
JLabel MyFrame_statusJLabel = null;

void MyFrame_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MyFrame_PATH = JR_lit("G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication");
   
   MyFrame_SAVE_PATH = JR_concat(JR_ofString((MyFrame_jclinit(), MyFrame_PATH)), JR_ofString(JR_lit("/save")));
   
   MyFrame_TEMPLATE_EXPORT_PATH = JR_concat(JR_ofString((MyFrame_jclinit(), MyFrame_PATH)), JR_ofString(JR_lit("/templates/export")));
}

void MyFrame_main_(JString * args)
{
      SmallIntegerSingletonFactory jtemp15;
      MyFrame jtemp16;
      CommonStrings jtemp17;
        {
            JR_Frame jtry11;
            Throwable jrethrow11 = null;
            JR_push(&jtry11);
            if (setjmp(jtry11.buf) == 0) {
            AngleFactory_getInstance();
            jtemp15 = SmallIntegerSingletonFactory_getInstance();
            jtemp15.init();
            jtemp16 = (MyFrame { }).jinit_MyFrame_0();
            jtemp16.show();
            JR_pop(&jtry11);
            } else {
            Throwable jcaught11 = jtry11.exception;
            if (JR_isA(jcaught11, class(Exception))) {
            Exception e = (Exception)jcaught11;
            LogUtil logUtil;
            logUtil = LogUtil_getInstance();
            jtemp17 = CommonStrings_getInstance();
            logUtil.put(jtemp17.EXCEPTION, null, JR_lit("main"), e);
            }
            else jrethrow11 = jcaught11;
            }
            if (jrethrow11 != null) JR_throw(jrethrow11);
        }
}


