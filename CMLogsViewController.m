#import "CMLogsViewController.h"
#import "CMLogStore.h"

@implementation CMLogsViewController {
    UITableView *_tableView;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"Logs";
    self.navigationItem.rightBarButtonItem = [[[UIBarButtonItem alloc]
        initWithTitle:@"Clear" style:UIBarButtonItemStylePlain target:self action:@selector(clearLogs)] autorelease];
    _tableView = [[UITableView alloc] initWithFrame:self.view.bounds style:UITableViewStylePlain];
    _tableView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    _tableView.dataSource = self;
    [self.view addSubview:_tableView];
}
- (void)clearLogs {
    [[CMLogStore sharedStore] clear];
    [_tableView reloadData];
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [[[CMLogStore sharedStore] entries] count];
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *reuse = @"LogCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:reuse];
    if (!cell) cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:reuse] autorelease];
    NSArray *entries = [[CMLogStore sharedStore] entries];
    cell.textLabel.text = [entries objectAtIndex:indexPath.row];
    cell.textLabel.font = [UIFont systemFontOfSize:12.0];
    return cell;
}
- (void)dealloc {
    [_tableView release];
    [super dealloc];
}
@end
