cdp_setup : dialog {
 label="CAD Device Points  1.1.1    /    1   准备";
 : text {label="【准备】          识别          核查          导出";}
 : boxed_column { label="图纸与设备点表";
  : text {key="dwg";width=62;}
  : text {key="sheet";width=62;}
  : text {key="fields";width=62;}
  : row {
   : button {key="csvfile";label="更换点表";}
   : button {key="map";label="字段映射";}
  }
 }
 : text {key="note";width=62;}
 : button {key="prepare";label="创建副本并扫描图纸";is_default=true;}
 : row {
  : button {key="more";label="更多工具";}
  : button {key="cancel";label="返回图纸";is_cancel=true;}
 }
}
cdp_types : dialog {
 label="CAD Device Points  1.1.1    /    2   识别";
 : text {label="  准备          【识别】          核查          导出";}
 : boxed_column { label="参与绑定的设备图块";
  : text {key="facts";width=62;}
  : list_box {key="types";height=5;width=62;}
  : text {key="range";width=62;}
  : row {
   : button {key="blocks";label="修改图块类型";}
   : button {key="calibrate";label="定位点校准";}
   : button {key="areas";label="范围与楼层";}
  }
 }
 : text {key="note";width=62;}
 : button {key="bindnow";label="确认以上类型并自动绑定";is_default=true;}
 : row {
  : button {key="back";label="上一步";}
  : button {key="continue";label="直接核查";}
  : button {key="more";label="更多工具";}
  : button {key="cancel";label="返回图纸";is_cancel=true;}
 }
}
cdp_review : dialog {
 label="CAD Device Points  1.1.1    /    3   核查";
 : text {label="  准备            识别          【核查】          导出";}
 : boxed_column {label="当前工作副本";
  : text {key="dwg";width=62;}
  : text {key="progress";width=62;}
  : image {key="meter";width=60;height=0.45;color=8;fixed_height=true;}
  : text {key="nums";width=62;}
 }
 : row {
  : button {key="issues";label="处理异常";}
  : button {key="ignoreall";label="忽略剩余未绑定";}
 }
 : row {
  : button {key="showlines";label="显示连线";}
  : button {key="isolate";label="孤立设备";}
 }
 : row {
  : button {key="info";label="查看设备信息";}
  : button {key="find";label="查找与改绑";}
 }
 : text {key="note";width=62;}
 : button {key="toexport";label="下一步   /   导出预览";is_default=true;}
 : row {
  : button {key="back";label="上一步";}
  : button {key="save";label="保存进度";}
  : button {key="more";label="更多工具";}
  : button {key="cancel";label="返回图纸";is_cancel=true;}
 }
}
cdp_export : dialog {
 label="CAD Device Points  1.1.1    /    4   导出";
 : text {label="  准备            识别            核查          【导出】";}
 : boxed_column {label="交付前核对";
  : text {key="dwg";width=62;}
  : text {key="totals";width=62;}
  : text {key="unresolved";width=62;}
  : text {label="外层块名 = 点表编号     属性 = DEVICE_ID / TYPE / FLOOR";}
  : text {label="设备按类型和楼层分层。手选对象统一放入参照块。";}
 }
 : text {label="选择保存路径后生成独立 DWG。工作副本可继续编辑。";}
 : text {key="note";width=62;}
 : boxed_column {label="建筑参照物（可选）";
  : text {key="refcount";width=62;}
  : text {label="点选或框选，块按整体选取。回车确认，Esc 取消。";}
  : row {
   : button {key="pickref";label="选择参照物";}
   : button {key="viewref";label="查看选择";}
   : button {key="resetref";label="清空选择";}
  }
  : toggle {key="outline";label="单独选中的填充仅导出边界轮廓";}
 }
 : button {key="finish";label="生成 Max 用设备 DWG…";}
 : button {key="report";label="导出检查与坐标 CSV";}
 : row {
  : button {key="back";label="上一步";is_default=true;}
  : button {key="save";label="保存进度";}
  : button {key="more";label="更多工具";}
  : button {key="cancel";label="返回图纸";is_cancel=true;}
 }
}
cdp_done : dialog {
 label="CAD Device Points  1.1.1    /    已生成设备 DWG";
 : boxed_column { label="已完成提取";
  : text {key="dwg";width=62;}
  : text {key="totals";width=62;}
  : text {key="check";width=62;}
  : text {key="note";width=62;}
 }
 : row {
  : button {key="info";label="查看设备信息";}
  : button {key="report";label="导出 CSV";}
 }
 : row {
  : button {key="more";label="更多工具";}
  : button {key="cancel";label="返回图纸";is_default=true;is_cancel=true;}
 }
}
cdp_map : dialog {
 label = "点表字段映射";
 : text {key="path";width=68;}
 : row {
  : popup_list {key="enc";label="编码";width=26;}
  : popup_list {key="sep";label="分隔符";width=24;}
  : button {key="reload";label="按此重读";}
 }
 : boxed_column {label="选择与 CAD 文字完全一致的编号列，保留前导零";
  : popup_list {key="m0";label="设备编号 *";width=54;}
  : popup_list {key="m1";label="设备类型";width=54;}
  : popup_list {key="m2";label="楼层";width=54;}
  : popup_list {key="m3";label="设备名称";width=54;}
  : popup_list {key="m4";label="建筑";width=54;}
  : popup_list {key="m5";label="备注";width=54;}
 }
 : list_box {key="preview";label="前 5 条记录";height=5;width=68;}
 ok_cancel;
}
cdp_pick : dialog {
 label="CAD Device Points";
 : text {key="title";width=72;}
 : list_box {key="list";width=76;height=14;allow_accept=true;}
 ok_cancel;
}
cdp_bind : dialog {
 label="设备检查 / 选中后定位或直接更正";
 : edit_box {key="search";label="编号包含";width=54;}
 : list_box {key="list";width=76;height=13;}
 : text {key="detail";width=76;}
 : row {
  : button {key="previous";label="上一个";}
  : button {key="skip";label="跳过当前";}
  : button {key="omit";label="忽略当前";}
 }
 : row {
  : button {key="zoom";label="定位并查看";}
  : button {key="fix";label="拾取正确图块";}
  : button {key="next";label="连续纠错";}
  : button {key="cancel";label="返回";is_cancel=true;}
 }
}
cdp_blocks : dialog {
 label="确认设备图块 / 跨图层匹配";
 : text {label="多选需参与匹配的块。建议根据最近编号统计生成，少量样本须人工勾选。";width=76;}
 : list_box {key="list";width=76;height=14;multiple_select=true;}
 : edit_box {label="搜索半径 / 文字高度";key="rad";edit_width=8;}
 : row {
  : button {key="suggest";label="恢复建议";}
  : button {key="sample";label="定位样例";}
  : button {key="type";label="设设备类型";}
 }
 ok_cancel;
}
cdp_filter : dialog {
 label="设备筛选与提取";
 : popup_list {key="kind";label="类型";width=52;}
 : popup_list {key="floor";label="楼层";}
 : popup_list {key="state";label="状态";}
 : popup_list {key="layer";label="图层";}
 : popup_list {key="block";label="图块";}
 : edit_box {key="keyword";label="编号包含";edit_width=32;}
 : toggle {key="text";label="包括关联文字";value="1";}
 : text {key="sum";width=55;}
 : row {
  : button {key="select";label="选中退出";}
  : button {key="isolate";label="孤立显示";}
  : button {key="zoom";label="缩放范围";}
 }
 : row {
  : button {key="move";label="移动点位";}
  : button {key="copy";label="复制展示";}
  : button {key="arrange";label="按类型排布";}
 }
 : row {
  : button {key="purgeview";label="清理展示副本";}
  : button {key="layout";label="新布局";}
  : button {key="wblock";label="另存所选 DWG";}
  : button {key="cancel";label="取消";is_cancel=true;}
 }
}

cdp_finish : dialog {
 label="生成 Max 用设备 DWG / 确认保存";
 : text {key="counts";width=72;}
 : text {key="outpath";width=72;}
 : text {key="references";width=72;}
 : list_box {key="exceptions";label="下列编号不会写成设备块";height=8;width=72;}
 : text {label="导出有效设备及所选参照物。工作副本可继续编辑。";}
 : row {
  : button {key="cancel";label="返回检查";is_cancel=true;is_default=true;}
  : button {key="accept";label="确认生成 DWG";width=38;}
 }
}
