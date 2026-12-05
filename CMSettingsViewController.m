#import "CMSettingsViewController.h"

@implementation CMSettingsViewController {
    UITableView *_tableView;
    NSArray *_items;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"Settings";
    _items = [[NSArray alloc] initWithObjects:
        @"Start core automatically — Off",
        @"Local HTTP port — 7890 (planned)",
        @"Local SOCKS port — 7891 (planned)",
        @"Log level — Info",
        @"About Clash Mini", nil];
    _tableView = [[UITableView alloc] initWithFrame:self.view.bounds style:UITableViewStyleGrouped];
    _tableView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    _tableView.dataSource = self;
    [self.view addSubview:_tableView];
}
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView { return 1; }
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section { return [_items count]; }
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *reuse = @"SettingCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:reuse];
    if (!cell) cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:reuse] autorelease];
    cell.textLabel.text = [_items objectAtIndex:indexPath.row];
    return cell;
}
- (void)dealloc {
    [_tableView release];
    [_items release];
    [super dealloc];
}
@end
